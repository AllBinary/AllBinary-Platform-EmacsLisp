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

(defclass Special4GameInputInterfaceProcessor (SpecialGameInputInterfaceProcessor)
  ())

    
(defun Special4GameInputInterfaceProcessor.jnew_1 (l_collidableDestroyableDamageableLayer)
  (let ((this (make-instance 'Special4GameInputInterfaceProcessor)))
    (Special4GameInputInterfaceProcessor.jinit_1 this l_collidableDestroyableDamageableLayer)
    this))

(defun Special4GameInputInterfaceProcessor.jinit_1 (this l_collidableDestroyableDamageableLayer)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SpecialGameInputInterfaceProcessor" 1 this l_collidableDestroyableDamageableLayer) nil)))
  this)

    
(unless (fboundp 'jm_processEvent_2) (cl-defgeneric jm_processEvent_2 (this p1 p2)))
(cl-defmethod jm_processEvent_2 ((this Special4GameInputInterfaceProcessor) l_allbinaryLayerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_special4_2 (JR.lexicalField this 'f_specialGameInputInterface) l_allbinaryLayerManager l_gameKeyEvent))))
(JR.inheritStatics "Special4GameInputInterfaceProcessor" "SpecialGameInputInterfaceProcessor")


(JR.classPackage "Special4GameInputInterfaceProcessor" "org.allbinary.game.layer.special")

