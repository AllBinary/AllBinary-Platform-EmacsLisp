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
;;;; package org.allbinary.game.ag.layer.weapon.mine

(defclass MineLayerFactory (JObject)
  ((f_viewPositionFactoryInterface :initform nil)))

(JR.registerInterfaces (quote MineLayerFactory) (quote (AllBinaryLayerFactoryInterface )))

    
(defun MineLayerFactory.jnew_1 (l_viewPositionFactoryInterface)
  (let ((this (make-instance 'MineLayerFactory)))
    (MineLayerFactory.jinit_1 this l_viewPositionFactoryInterface)
    this))

(defun MineLayerFactory.jinit_1 (this l_viewPositionFactoryInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_viewPositionFactoryInterface) l_viewPositionFactoryInterface)))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this MineLayerFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MineLayer.jnew_1 (jm_getInstance_0 (JR.lexicalField this 'f_viewPositionFactoryInterface)))))))
(JR.inheritStatics "MineLayerFactory" "AllBinaryLayerFactoryInterface")


(JR.classPackage "MineLayerFactory" "org.allbinary.game.ag.layer.weapon.mine")

