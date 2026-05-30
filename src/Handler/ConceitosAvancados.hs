{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeFamilies #-}
module Handler.ConceitosAvancados where

import Import

getConceitosAvancadosR :: Handler Html
getConceitosAvancadosR = defaultLayout $ do
    setTitle "Conceitos Avançados - Monad Transformers"
    $(widgetFile "conceitosavancados")
