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
;;;; package org.allbinary.game.input.event

(defclass GameKeyEventUtil (JObject)
  ())

    
(defun GameKeyEventUtil.jnew_0 ()
  (let ((this (make-instance 'GameKeyEventUtil)))
    (GameKeyEventUtil.jinit_0 this)
    this))

(defun GameKeyEventUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GameKeyEventUtil.jm_getKey_1 (l_anyType)
  (let (l_gameKeyEvent)
    (cl-block jreturn
        (setf l_gameKeyEvent l_anyType)
        (cl-return-from jreturn (jm_getKey_0 l_gameKeyEvent)))))


(JR.classPackage "GameKeyEventUtil" "org.allbinary.game.input.event")

