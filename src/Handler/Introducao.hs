{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeFamilies #-}
module Handler.Introducao where

import Import

getIntroducaoR :: Handler Html
getIntroducaoR = defaultLayout $ do
    setTitle "Introdução aos Monad Transformers"
    $(widgetFile "introducao")
