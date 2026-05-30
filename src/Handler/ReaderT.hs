{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeFamilies #-}
module Handler.ReaderT where

import Import

getReaderTR :: Handler Html
getReaderTR = defaultLayout $ do
    setTitle "ReaderT - Monad Transformers"
    $(widgetFile "readert")
