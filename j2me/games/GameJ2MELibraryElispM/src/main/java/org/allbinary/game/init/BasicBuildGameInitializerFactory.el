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

(defclass BasicBuildGameInitializerFactory (JObject)
  ())

(JR.registerInterfaces (quote BasicBuildGameInitializerFactory) (quote (GameInitializationInterfaceFactoryInterface )))

(defvar BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY :jnone)
(defun BasicBuildGameInitializerFactory.jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY ()
  (when (eq BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY :jnone) (setq BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY nil) (setq BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY (BasicBuildGameInitializerFactory.jnew_0)))
  BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY)
(defun BasicBuildGameInitializerFactory.jset_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY (value) (setq BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY value))
(gv-define-simple-setter BasicBuildGameInitializerFactory.jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY BasicBuildGameInitializerFactory.jset_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY)

(defun BasicBuildGameInitializerFactory.jnew_0 ()
  (let ((this (make-instance 'BasicBuildGameInitializerFactory)))
    (BasicBuildGameInitializerFactory.jinit_0 this)
    this))

(defun BasicBuildGameInitializerFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this BasicBuildGameInitializerFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BaseGameInitialization.jstatic_NULL_BASE_GAME_INITIALIZATION)))))
(JR.inheritStatics "BasicBuildGameInitializerFactory" "GameInitializationInterfaceFactoryInterface")


(JR.classPackage "BasicBuildGameInitializerFactory" "org.allbinary.game.init")

