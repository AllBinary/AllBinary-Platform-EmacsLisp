;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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

(defclass DemoGameMidletJs (JObject)
  ())

(defun DemoGameMidletJs.jnew_0 ()
  (let ((this (make-instance 'DemoGameMidletJs)))
    (DemoGameMidletJs.jinit_0 this)
    this))

(defun DemoGameMidletJs.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_createDemoGameCanvasRunnableInterface_0) (cl-defgeneric jm_createDemoGameCanvasRunnableInterface_0 (this)))
(cl-defmethod jm_createDemoGameCanvasRunnableInterface_0 ((this DemoGameMidletJs))
  (JR.throw (JR.newException "AbstractMethodError" "createDemoGameCanvasRunnableInterface")))


(JR.classPackage "DemoGameMidletJs" "org.allbinary.game.midlet")

