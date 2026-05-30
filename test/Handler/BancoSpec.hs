{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
module Handler.BancoSpec (spec) where

import qualified Database.Persist as Persist
import Database.Persist.Sql (fromSqlKey)
import TestImport

spec :: Spec
spec = withApp $ do
    describe "BancoR" $ do
        it "creates, updates and deletes a transformer example" $ do
            request $ do
                setMethod "POST"
                setUrl BancoR
                addPostParam "action" "create"
                addPostParam "title" "Validação com MaybeT"
                addPostParam "transformer" "MaybeT"
                addPostParam "summary" "Usa MaybeT para parar quando falta um campo."
                addPostParam "code" "runMaybeT fluxo"

            statusIs 303

            created <- runDB $ selectList
                [TransformerExampleTitle ==. "Validação com MaybeT"]
                []
            Entity exampleId _ <-
                case created of
                    [entity] -> pure entity
                    _ -> error "expected one created example"

            get BancoR
            statusIs 200
            bodyContains "Validação com MaybeT"
            bodyContains "runMaybeT fluxo"

            request $ do
                setMethod "POST"
                setUrl BancoR
                addPostParam "action" "update"
                addPostParam "exampleId" $ tshow $ fromSqlKey exampleId
                addPostParam "title" "Validação atualizada"
                addPostParam "transformer" "ReaderT"
                addPostParam "summary" "Agora o exemplo fala sobre ambiente compartilhado."
                addPostParam "code" "runReaderT fluxo config"

            statusIs 303

            updatedMaybe <- runDB $ Persist.get exampleId
            updated <-
                case updatedMaybe of
                    Just entity -> pure entity
                    Nothing -> error "expected updated example"
            assertEq "updated title" "Validação atualizada" $
                transformerExampleTitle updated
            assertEq "updated transformer" "ReaderT" $
                transformerExampleTransformer updated

            request $ do
                setMethod "POST"
                setUrl BancoR
                addPostParam "action" "delete"
                addPostParam "exampleId" $ tshow $ fromSqlKey exampleId

            statusIs 303

            deleted <- runDB $ Persist.get exampleId
            assertEq "deleted example" Nothing deleted

        it "does not save incomplete examples" $ do
            request $ do
                setMethod "POST"
                setUrl BancoR
                addPostParam "action" "create"
                addPostParam "title" " "
                addPostParam "transformer" "MaybeT"
                addPostParam "summary" ""

            statusIs 303

            examples <- runDB $ selectList ([] :: [Filter TransformerExample]) []
            assertEq "no examples saved" 0 $ length examples
