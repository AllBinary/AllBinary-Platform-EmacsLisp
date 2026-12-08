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
;;;; package org.allbinary.game.layer.special

(defclass SpecialRightGameInputInterfaceProcessor (SpecialGameInputInterfaceProcessor)
  ())

    
(defun SpecialRightGameInputInterfaceProcessor.jnew_1 (l_collidableDestroyableDamageableLayer)
  (let ((this (make-instance 'SpecialRightGameInputInterfaceProcessor)))
    (SpecialRightGameInputInterfaceProcessor.jinit_1 this l_collidableDestroyableDamageableLayer)
    this))

(defun SpecialRightGameInputInterfaceProcessor.jinit_1 (this l_collidableDestroyableDamageableLayer)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SpecialGameInputInterfaceProcessor" 1 this l_collidableDestroyableDamageableLayer) nil)))
  this)

    
(unless (fboundp 'jm_processEvent_2) (cl-defgeneric jm_processEvent_2 (this p1 p2)))
(cl-defmethod jm_processEvent_2 ((this SpecialRightGameInputInterfaceProcessor) l_allbinaryLayerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_right_0 (JR.lexicalField this 'f_specialGameInputInterface)))))
(JR.inheritStatics "SpecialRightGameInputInterfaceProcessor" "SpecialGameInputInterfaceProcessor")


(JR.classPackage "SpecialRightGameInputInterfaceProcessor" "org.allbinary.game.layer.special")

