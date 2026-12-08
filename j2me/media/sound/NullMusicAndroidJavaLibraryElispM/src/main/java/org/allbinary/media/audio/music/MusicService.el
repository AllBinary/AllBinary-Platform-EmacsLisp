;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media.audio.music

(defclass MusicService (BaseMusicService)
  ())

(defun MusicService.jnew_0 ()
  (let ((this (make-instance 'MusicService)))
    (MusicService.jinit_0 this)
    this))

(defun MusicService.jinit_0 (this)
  (JR.superInit "BaseMusicService" 0 this)
  this)
(JR.inheritStatics "MusicService" "BaseMusicService")


(JR.classPackage "MusicService" "org.allbinary.media.audio.music")

