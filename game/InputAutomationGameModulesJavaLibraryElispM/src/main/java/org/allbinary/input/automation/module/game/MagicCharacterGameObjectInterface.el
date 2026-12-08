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
;;;; package org.allbinary.input.automation.module.game

(defclass MagicCharacterGameObjectInterface (JObject)
  ())

(defun MagicCharacterGameObjectInterface.jnew_0 ()
  (let ((this (make-instance 'MagicCharacterGameObjectInterface)))
    (MagicCharacterGameObjectInterface.jinit_0 this)
    this))

(defun MagicCharacterGameObjectInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getHitPointGameObjectInterface_0) (cl-defgeneric jm_getHitPointGameObjectInterface_0 (this)))
(cl-defmethod jm_getHitPointGameObjectInterface_0 ((this MagicCharacterGameObjectInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHitPointGameObjectInterface")))

    
(unless (fboundp 'jm_getMagicGameObjectInterface_0) (cl-defgeneric jm_getMagicGameObjectInterface_0 (this)))
(cl-defmethod jm_getMagicGameObjectInterface_0 ((this MagicCharacterGameObjectInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMagicGameObjectInterface")))


(JR.classPackage "MagicCharacterGameObjectInterface" "org.allbinary.input.automation.module.game")

