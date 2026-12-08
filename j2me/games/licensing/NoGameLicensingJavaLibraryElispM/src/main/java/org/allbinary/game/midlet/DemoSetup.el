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
;;;; package org.allbinary.game.midlet

(defclass DemoSetup (JObject)
  ())

(defun DemoSetup.jnew_0 ()
  (let ((this (make-instance 'DemoSetup)))
    (DemoSetup.jinit_0 this)
    this))

(defun DemoSetup.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this DemoSetup) l_gameMidlet)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "DemoSetup" "org.allbinary.game.midlet")

