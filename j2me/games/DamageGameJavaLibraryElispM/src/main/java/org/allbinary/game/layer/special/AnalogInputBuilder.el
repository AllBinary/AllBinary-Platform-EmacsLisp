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

(defclass AnalogInputBuilder (JObject)
  ())

(defvar AnalogInputBuilder.jcell_instance :jnone)
(defun AnalogInputBuilder.jstatic_instance ()
  (when (eq AnalogInputBuilder.jcell_instance :jnone) (setq AnalogInputBuilder.jcell_instance nil) (setq AnalogInputBuilder.jcell_instance (AnalogInputBuilder.jnew_0)))
  AnalogInputBuilder.jcell_instance)
(defun AnalogInputBuilder.jset_instance (value) (setq AnalogInputBuilder.jcell_instance value))
(gv-define-simple-setter AnalogInputBuilder.jstatic_instance AnalogInputBuilder.jset_instance)

(defun AnalogInputBuilder.jnew_0 ()
  (let ((this (make-instance 'AnalogInputBuilder)))
    (AnalogInputBuilder.jinit_0 this)
    this))

(defun AnalogInputBuilder.jinit_0 (this)
  this)

    
(defun AnalogInputBuilder.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AnalogInputBuilder.jstatic_instance)))))

    
(unless (fboundp 'jm_disable_2) (cl-defgeneric jm_disable_2 (this p1 p2)))
(cl-defmethod jm_disable_2 ((this AnalogInputBuilder) l_inputProcessorArray l_collidableDestroyableDamageableLayer)
  (let ()
    (cl-block jreturn
        (setf (aref l_inputProcessorArray (Canvas.jstatic_UP)) (SpecialUpGameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer))
        (setf (aref l_inputProcessorArray (Canvas.jstatic_DOWN)) (SpecialDownGameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer))
        (setf (aref l_inputProcessorArray (Canvas.jstatic_RIGHT)) (SpecialRightGameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer))
        (setf (aref l_inputProcessorArray (Canvas.jstatic_LEFT)) (SpecialLeftGameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer))
        (setf (aref l_inputProcessorArray (Canvas.jstatic_KEY_NUM0)) (Special1GameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer))
        (setf (aref l_inputProcessorArray (Canvas.jstatic_KEY_NUM5)) (Special3GameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer)))))

    
(unless (fboundp 'jm_enable_2) (cl-defgeneric jm_enable_2 (this p1 p2)))
(cl-defmethod jm_enable_2 ((this AnalogInputBuilder) l_inputProcessorArray l_collidableDestroyableDamageableLayer)
  (let ()
    (cl-block jreturn
        (setf (aref l_inputProcessorArray (Canvas.jstatic_UP)) (SpecialAnalogUpGameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer))
        (setf (aref l_inputProcessorArray (Canvas.jstatic_DOWN)) (SpecialAnalogDownGameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer))
        (setf (aref l_inputProcessorArray (Canvas.jstatic_RIGHT)) (SpecialAnalogRightGameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer))
        (setf (aref l_inputProcessorArray (Canvas.jstatic_LEFT)) (SpecialAnalogLeftGameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer))
        (setf (aref l_inputProcessorArray (Canvas.jstatic_KEY_NUM0)) (SpecialAnalogLeftTriggerGameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer))
        (setf (aref l_inputProcessorArray (Canvas.jstatic_KEY_NUM5)) (SpecialAnalogRightTriggerGameInputProcessor.jnew_1 l_collidableDestroyableDamageableLayer)))))


(JR.classPackage "AnalogInputBuilder" "org.allbinary.game.layer.special")

