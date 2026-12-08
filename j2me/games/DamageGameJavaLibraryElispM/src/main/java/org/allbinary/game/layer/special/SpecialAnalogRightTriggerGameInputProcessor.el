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

(defclass SpecialAnalogRightTriggerGameInputProcessor (SpecialGameInputProcessor)
  ())

    
(defun SpecialAnalogRightTriggerGameInputProcessor.jnew_1 (l_collidableDestroyableDamageableLayer)
  (let ((this (make-instance 'SpecialAnalogRightTriggerGameInputProcessor)))
    (SpecialAnalogRightTriggerGameInputProcessor.jinit_1 this l_collidableDestroyableDamageableLayer)
    this))

(defun SpecialAnalogRightTriggerGameInputProcessor.jinit_1 (this l_collidableDestroyableDamageableLayer)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SpecialGameInputProcessor" 1 this l_collidableDestroyableDamageableLayer) nil)))
  this)

    
(unless (fboundp 'jm_processAnalog_3) (cl-defgeneric jm_processAnalog_3 (this p1 p2 p3)))
(cl-defmethod jm_processAnalog_3 ((this SpecialAnalogRightTriggerGameInputProcessor) l_allbinaryLayerManager l_gameKeyEvent l_yAnalogValue)
  (let ()
    (cl-block jreturn
        (jm_rightTrigger_3 (JR.lexicalField this 'f_collidableDestroyableDamageableLayer) l_allbinaryLayerManager l_gameKeyEvent l_yAnalogValue))))
(JR.inheritStatics "SpecialAnalogRightTriggerGameInputProcessor" "SpecialGameInputProcessor")


(JR.classPackage "SpecialAnalogRightTriggerGameInputProcessor" "org.allbinary.game.layer.special")

