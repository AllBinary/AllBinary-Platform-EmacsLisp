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
;;;; package org.allbinary.media.audio

(defclass Controllable2 (JObject)
  ())

(defun Controllable2.jnew_0 ()
  (let ((this (make-instance 'Controllable2)))
    (Controllable2.jinit_0 this)
    this))

(defun Controllable2.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setVolume_2) (cl-defgeneric jm_setVolume_2 (this p1 p2)))
(cl-defmethod jm_setVolume_2 ((this Controllable2) l_leftVolume l_rightVolume)
  (JR.throw (JR.newException "AbstractMethodError" "setVolume")))


(JR.classPackage "Controllable2" "org.allbinary.media.audio")

