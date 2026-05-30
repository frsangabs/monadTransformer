{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeFamilies #-}
module Handler.MaybeT where

import Import

getMaybeTR :: Handler Html
getMaybeTR = defaultLayout $ do
    setTitle "MaybeT - Monad Transformers"
    $(widgetFile "maybet")
