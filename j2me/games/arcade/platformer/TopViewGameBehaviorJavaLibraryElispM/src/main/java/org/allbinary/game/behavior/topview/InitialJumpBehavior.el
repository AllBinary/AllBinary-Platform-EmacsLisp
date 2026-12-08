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
;;;; package org.allbinary.game.behavior.topview

(defclass InitialJumpBehavior (JObject)
  ())

(defun InitialJumpBehavior.jnew_0 ()
  (let ((this (make-instance 'InitialJumpBehavior)))
    (InitialJumpBehavior.jinit_0 this)
    this))

(defun InitialJumpBehavior.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this InitialJumpBehavior))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "InitialJumpBehavior" "org.allbinary.game.behavior.topview")

