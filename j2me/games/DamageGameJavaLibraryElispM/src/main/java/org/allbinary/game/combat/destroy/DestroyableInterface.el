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
;;;; package org.allbinary.game.combat.destroy

(defclass DestroyableInterface (JObject)
  ())

(JR.registerInterfaces (quote DestroyableInterface) (quote (NamedInterface )))

(defun DestroyableInterface.jnew_0 ()
  (let ((this (make-instance 'DestroyableInterface)))
    (DestroyableInterface.jinit_0 this)
    this))

(defun DestroyableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isDestroyed_0) (cl-defgeneric jm_isDestroyed_0 (this)))
(cl-defmethod jm_isDestroyed_0 ((this DestroyableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isDestroyed")))
(JR.inheritStatics "DestroyableInterface" "NamedInterface")


(JR.classPackage "DestroyableInterface" "org.allbinary.game.combat.destroy")

