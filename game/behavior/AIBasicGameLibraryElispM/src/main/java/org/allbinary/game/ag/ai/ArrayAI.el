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

(defclass ArrayAI (BasicAI)
  ((f_artificialIntelligenceInterfaceArray :initform nil)))

    
(defun ArrayAI.jnew_3 (l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'ArrayAI)))
    (ArrayAI.jinit_3 this l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
    this))

(defun ArrayAI.jinit_3 (this l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
     nil)
        (setf (JR.lexicalField this 'f_artificialIntelligenceInterfaceArray) l_artificialIntelligenceInterface)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this ArrayAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (length (JR.lexicalField this 'f_artificialIntelligenceInterfaceArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_processAI_1 (aref (JR.lexicalField this 'f_artificialIntelligenceInterfaceArray) l_index) l_allBinaryLayerManager))
                (setf l_index (JR.i32 (+ l_index 1))))))))))

    
(unless (fboundp 'jm_getArtificialIntelligenceInterface_0) (cl-defgeneric jm_getArtificialIntelligenceInterface_0 (this)))
(cl-defmethod jm_getArtificialIntelligenceInterface_0 ((this ArrayAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_artificialIntelligenceInterfaceArray)))))
(JR.inheritStatics "ArrayAI" "BasicAI")


(JR.classPackage "ArrayAI" "org.allbinary.game.ag.ai")

