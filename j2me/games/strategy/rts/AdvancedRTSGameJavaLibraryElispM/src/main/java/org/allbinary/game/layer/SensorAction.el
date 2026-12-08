;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass SensorAction (JObject)
  ((f_name :initform nil)))

    
(defun SensorAction.jnew_1 (l_name)
  (let ((this (make-instance 'SensorAction)))
    (SensorAction.jinit_1 this l_name)
    this))

(defun SensorAction.jinit_1 (this l_name)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)))
  this)


(JR.classPackage "SensorAction" "org.allbinary.game.layer")

