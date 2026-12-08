;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game

(defclass GameInfoCopyFactory (JObject)
  ())

(defun GameInfoCopyFactory.jnew_0 ()
  (let ((this (make-instance 'GameInfoCopyFactory)))
    (GameInfoCopyFactory.jinit_0 this)
    this))

(defun GameInfoCopyFactory.jinit_0 (this)
  this)

    
(defun GameInfoCopyFactory.jm_getInstanceMaxLevel_2 (l_gameInfo l_maxLevel)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameInfo.jnew_5 (jm_getGameType_0 l_gameInfo) (jm_getGameMode_0 l_gameInfo) (jm_getPlayerType_0 l_gameInfo) l_maxLevel (jm_getCurrentLevel_0 l_gameInfo))))))

    
(defun GameInfoCopyFactory.jm_getInstance_1 (l_gameInfo)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameInfo.jnew_5 (jm_getGameType_0 l_gameInfo) (jm_getGameMode_0 l_gameInfo) (jm_getPlayerType_0 l_gameInfo) (jm_getHighestLevel_0 l_gameInfo) (jm_getCurrentLevel_0 l_gameInfo))))))


(JR.classPackage "GameInfoCopyFactory" "org.allbinary.game")

