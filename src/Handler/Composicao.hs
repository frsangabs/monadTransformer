{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeFamilies #-}
module Handler.Composicao where

import Import

getComposicaoR :: Handler Html
getComposicaoR = defaultLayout $ do
    setTitle "Composição - Monad Transformers"
    $(widgetFile "composicao")
