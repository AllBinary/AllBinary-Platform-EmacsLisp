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
;;;; package org.allbinary.game.ag.ai

(defclass SpinnerAI (BasicAI)
  ((f_isEven :initform nil)
   (f_direction :initform nil)))

    
(defun SpinnerAI.jnew_3 (l_direction l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'SpinnerAI)))
    (SpinnerAI.jinit_3 this l_direction l_ownerLayerInterface l_gameInput)
    this))

(defun SpinnerAI.jinit_3 (this l_direction l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
    
     nil)
        (setf (JR.lexicalField this 'f_direction) l_direction)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this SpinnerAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (JR.lexicalField this 'f_isEven)
            (progn
            (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (aref (JR.lexicalField this 'f_direction) 0))
            (setf (JR.lexicalField this 'f_isEven) nil))
            (progn
            (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (Canvas.jstatic_KEY_NUM1))
            (setf (JR.lexicalField this 'f_isEven) t)))))))
(JR.inheritStatics "SpinnerAI" "BasicAI")


(JR.classPackage "SpinnerAI" "org.allbinary.game.ag.ai")

