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
;;;; package org.allbinary.game.layer.unit

(defclass UnitGameInputProcessor (GameInputProcessor)
  ((f_unitLayer :initform nil)))

    
(defun UnitGameInputProcessor.jnew_1 (l_unitLayer)
  (let ((this (make-instance 'UnitGameInputProcessor)))
    (UnitGameInputProcessor.jinit_1 this l_unitLayer)
    this))

(defun UnitGameInputProcessor.jinit_1 (this l_unitLayer)
  (JR.superInit "GameInputProcessor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_unitLayer) l_unitLayer)))
  this)
(JR.inheritStatics "UnitGameInputProcessor" "GameInputProcessor")


(JR.classPackage "UnitGameInputProcessor" "org.allbinary.game.layer.unit")

