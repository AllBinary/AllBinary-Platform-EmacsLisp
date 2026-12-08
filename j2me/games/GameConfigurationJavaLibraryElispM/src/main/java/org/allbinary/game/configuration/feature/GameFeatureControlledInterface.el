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
;;;; package org.allbinary.game.configuration.feature

(defclass GameFeatureControlledInterface (JObject)
  ())

(defun GameFeatureControlledInterface.jnew_0 ()
  (let ((this (make-instance 'GameFeatureControlledInterface)))
    (GameFeatureControlledInterface.jinit_0 this)
    this))

(defun GameFeatureControlledInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this GameFeatureControlledInterface) l_level)
  (JR.throw (JR.newException "AbstractMethodError" "init")))

    
(unless (fboundp 'jm_isFeature_0) (cl-defgeneric jm_isFeature_0 (this)))
(cl-defmethod jm_isFeature_0 ((this GameFeatureControlledInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isFeature")))

    
(unless (fboundp 'jm_isLoadingLevel_1) (cl-defgeneric jm_isLoadingLevel_1 (this p1)))
(cl-defmethod jm_isLoadingLevel_1 ((this GameFeatureControlledInterface) l_level)
  (JR.throw (JR.newException "AbstractMethodError" "isLoadingLevel")))


(JR.classPackage "GameFeatureControlledInterface" "org.allbinary.game.configuration.feature")

