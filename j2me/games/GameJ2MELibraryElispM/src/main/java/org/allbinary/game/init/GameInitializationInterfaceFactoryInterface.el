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
;;;; package org.allbinary.game.init

(defclass GameInitializationInterfaceFactoryInterface (JObject)
  ())

(defun GameInitializationInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'GameInitializationInterfaceFactoryInterface)))
    (GameInitializationInterfaceFactoryInterface.jinit_0 this)
    this))

(defun GameInitializationInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this GameInitializationInterfaceFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))


(JR.classPackage "GameInitializationInterfaceFactoryInterface" "org.allbinary.game.init")

