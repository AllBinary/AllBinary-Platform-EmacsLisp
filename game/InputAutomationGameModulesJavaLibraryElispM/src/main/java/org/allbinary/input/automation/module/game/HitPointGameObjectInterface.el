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

(defclass HitPointGameObjectInterface (JObject)
  ())

(JR.registerInterfaces (quote HitPointGameObjectInterface) (quote (MeteredGameObjectInterface )))

(defun HitPointGameObjectInterface.jnew_0 ()
  (let ((this (make-instance 'HitPointGameObjectInterface)))
    (HitPointGameObjectInterface.jinit_0 this)
    this))

(defun HitPointGameObjectInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isMoreThan_1) (cl-defgeneric jm_isMoreThan_1 (this p1)))
(cl-defmethod jm_isMoreThan_1 ((this HitPointGameObjectInterface) l_aFloat)
  (JR.throw (JR.newException "AbstractMethodError" "isMoreThan")))

    
(unless (fboundp 'jm_isCloseDeath_0) (cl-defgeneric jm_isCloseDeath_0 (this)))
(cl-defmethod jm_isCloseDeath_0 ((this HitPointGameObjectInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isCloseDeath")))

    
(unless (fboundp 'jm_isDamaged_0) (cl-defgeneric jm_isDamaged_0 (this)))
(cl-defmethod jm_isDamaged_0 ((this HitPointGameObjectInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isDamaged")))
(JR.inheritStatics "HitPointGameObjectInterface" "MeteredGameObjectInterface")


(JR.classPackage "HitPointGameObjectInterface" "org.allbinary.input.automation.module.game")

