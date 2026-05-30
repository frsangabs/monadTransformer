{-# LANGUAGE CPP #-}
{-# LANGUAGE NoRebindableSyntax #-}
{-# OPTIONS_GHC -fno-warn-missing-import-lists #-}
{-# OPTIONS_GHC -w #-}
module Paths_Projeto_canara (
    version,
    getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir,
    getDataFileName, getSysconfDir
  ) where


import qualified Control.Exception as Exception
import qualified Data.List as List
import Data.Version (Version(..))
import System.Environment (getEnv)
import Prelude


#if defined(VERSION_base)

#if MIN_VERSION_base(4,0,0)
catchIO :: IO a -> (Exception.IOException -> IO a) -> IO a
#else
catchIO :: IO a -> (Exception.Exception -> IO a) -> IO a
#endif

#else
catchIO :: IO a -> (Exception.IOException -> IO a) -> IO a
#endif
catchIO = Exception.catch

version :: Version
version = Version [0,0,0] []

getDataFileName :: FilePath -> IO FilePath
getDataFileName name = do
  dir <- getDataDir
  return (dir `joinFileName` name)

getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir :: IO FilePath



bindir, libdir, dynlibdir, datadir, libexecdir, sysconfdir :: FilePath
bindir     = "C:\\Users\\Santos\\.codex\\worktrees\\36ff\\Projeto-canara\\.stack-work\\install\\38cb876a\\bin"
libdir     = "C:\\Users\\Santos\\.codex\\worktrees\\36ff\\Projeto-canara\\.stack-work\\install\\38cb876a\\lib\\x86_64-windows-ghc-9.2.8\\Projeto-canara-0.0.0-2hkvOQcX6VHIWlpQYOpDSW-Projeto-canara"
dynlibdir  = "C:\\Users\\Santos\\.codex\\worktrees\\36ff\\Projeto-canara\\.stack-work\\install\\38cb876a\\lib\\x86_64-windows-ghc-9.2.8"
datadir    = "C:\\Users\\Santos\\.codex\\worktrees\\36ff\\Projeto-canara\\.stack-work\\install\\38cb876a\\share\\x86_64-windows-ghc-9.2.8\\Projeto-canara-0.0.0"
libexecdir = "C:\\Users\\Santos\\.codex\\worktrees\\36ff\\Projeto-canara\\.stack-work\\install\\38cb876a\\libexec\\x86_64-windows-ghc-9.2.8\\Projeto-canara-0.0.0"
sysconfdir = "C:\\Users\\Santos\\.codex\\worktrees\\36ff\\Projeto-canara\\.stack-work\\install\\38cb876a\\etc"

getBinDir     = catchIO (getEnv "Projeto_canara_bindir")     (\_ -> return bindir)
getLibDir     = catchIO (getEnv "Projeto_canara_libdir")     (\_ -> return libdir)
getDynLibDir  = catchIO (getEnv "Projeto_canara_dynlibdir")  (\_ -> return dynlibdir)
getDataDir    = catchIO (getEnv "Projeto_canara_datadir")    (\_ -> return datadir)
getLibexecDir = catchIO (getEnv "Projeto_canara_libexecdir") (\_ -> return libexecdir)
getSysconfDir = catchIO (getEnv "Projeto_canara_sysconfdir") (\_ -> return sysconfdir)




joinFileName :: String -> String -> FilePath
joinFileName ""  fname = fname
joinFileName "." fname = fname
joinFileName dir ""    = dir
joinFileName dir fname
  | isPathSeparator (List.last dir) = dir ++ fname
  | otherwise                       = dir ++ pathSeparator : fname

pathSeparator :: Char
pathSeparator = '\\'

isPathSeparator :: Char -> Bool
isPathSeparator c = c == '/' || c == '\\'
