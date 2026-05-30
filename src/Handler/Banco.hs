{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeFamilies #-}
module Handler.Banco where

import Control.Monad.Trans.Maybe (MaybeT (..), runMaybeT)
import qualified Data.Text.Read as TR
import Database.Persist.Sql (fromSqlKey, toSqlKey)
import Import
import qualified Data.Text as T

data ExampleInput = ExampleInput
    { inputTitle :: Text
    , inputTransformer :: Text
    , inputSummary :: Text
    , inputCode :: Maybe Text
    }

getBancoR :: Handler Html
getBancoR = do
    examples <- runDB $ selectList [] [Desc TransformerExampleCreatedAt]
    defaultLayout $ do
        setTitle "Banco de Exemplos - Monad Transformers"
        $(widgetFile "banco")

postBancoR :: Handler Html
postBancoR = do
    action <- fromMaybe "create" <$> lookupPostParam "action"
    case action of
        "update" -> updateExample
        "delete" -> deleteExample
        _ -> createExample

createExample :: Handler Html
createExample = do
    input <- runMaybeT readExampleInput
    case input of
        Nothing -> do
            setMessage "Preencha título, transformer e resumo."
            redirect BancoR
        Just example -> do
            now <- liftIO getCurrentTime
            _ <- runDB $ insert TransformerExample
                { transformerExampleTitle = inputTitle example
                , transformerExampleTransformer = inputTransformer example
                , transformerExampleSummary = inputSummary example
                , transformerExampleCode = inputCode example
                , transformerExampleCreatedAt = now
                }
            setMessage "Exemplo salvo no banco."
            redirect BancoR

updateExample :: Handler Html
updateExample = do
    input <- runMaybeT $ (,) <$> readExampleId <*> readExampleInput
    case input of
        Nothing -> do
            setMessage "Não foi possível atualizar o exemplo."
            redirect BancoR
        Just (exampleId, example) -> do
            runDB $ update exampleId
                [ TransformerExampleTitle =. inputTitle example
                , TransformerExampleTransformer =. inputTransformer example
                , TransformerExampleSummary =. inputSummary example
                , TransformerExampleCode =. inputCode example
                ]
            setMessage "Exemplo atualizado."
            redirect BancoR

deleteExample :: Handler Html
deleteExample = do
    exampleId <- runMaybeT readExampleId
    case exampleId of
        Nothing -> setMessage "Não foi possível excluir o exemplo."
        Just key -> do
            runDB $ delete key
            setMessage "Exemplo excluído."
    redirect BancoR

readExampleInput :: MaybeT Handler ExampleInput
readExampleInput = ExampleInput
    <$> requiredParam "title"
    <*> requiredParam "transformer"
    <*> requiredParam "summary"
    <*> optionalParam "code"

requiredParam :: Text -> MaybeT Handler Text
requiredParam field = do
    raw <- MaybeT $ lookupPostParam field
    let value = T.strip raw
    guard $ not $ T.null value
    pure value

optionalParam :: Text -> MaybeT Handler (Maybe Text)
optionalParam field = do
    raw <- lift $ lookupPostParam field
    pure $ case T.strip <$> raw of
        Just value | not (T.null value) -> Just value
        _ -> Nothing

readExampleId :: MaybeT Handler TransformerExampleId
readExampleId = do
    raw <- requiredParam "exampleId"
    MaybeT $ pure $ parseExampleId raw

parseExampleId :: Text -> Maybe TransformerExampleId
parseExampleId raw =
    case TR.decimal raw of
        Right (value, rest) | T.null (T.strip rest) ->
            Just $ toSqlKey (value :: Int64)
        _ -> Nothing

exampleKeyValue :: TransformerExampleId -> Int64
exampleKeyValue = fromSqlKey
