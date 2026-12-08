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

(defclass CollidableBaseBehaviorFactoryInterface (JObject)
  ())

(defun CollidableBaseBehaviorFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'CollidableBaseBehaviorFactoryInterface)))
    (CollidableBaseBehaviorFactoryInterface.jinit_0 this)
    this))

(defun CollidableBaseBehaviorFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_createBehavior_0) (cl-defgeneric jm_createBehavior_0 (this)))
(cl-defmethod jm_createBehavior_0 ((this CollidableBaseBehaviorFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "createBehavior")))


(JR.classPackage "CollidableBaseBehaviorFactoryInterface" "org.allbinary.game.collision")

