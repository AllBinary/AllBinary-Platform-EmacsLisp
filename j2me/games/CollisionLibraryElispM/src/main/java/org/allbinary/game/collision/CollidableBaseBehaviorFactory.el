;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.collision

(defclass CollidableBaseBehaviorFactory (JObject)
  ())

(JR.registerInterfaces (quote CollidableBaseBehaviorFactory) (quote (CollidableBaseBehaviorFactoryInterface )))

(defun CollidableBaseBehaviorFactory.jnew_0 ()
  (let ((this (make-instance 'CollidableBaseBehaviorFactory)))
    (CollidableBaseBehaviorFactory.jinit_0 this)
    this))

(defun CollidableBaseBehaviorFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_createBehavior_0) (cl-defgeneric jm_createBehavior_0 (this)))
(cl-defmethod jm_createBehavior_0 ((this CollidableBaseBehaviorFactory))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "CollidableBaseBehaviorFactory" "CollidableBaseBehaviorFactoryInterface")


(JR.classPackage "CollidableBaseBehaviorFactory" "org.allbinary.game.collision")

