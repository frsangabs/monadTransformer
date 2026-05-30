{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeFamilies #-}
module Handler.StateT where

import Import

getStateTR :: Handler Html
getStateTR = defaultLayout $ do
    setTitle "StateT - Monad Transformers"
    $(widgetFile "statet")
