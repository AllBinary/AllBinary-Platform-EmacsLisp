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
;;;; package org.allbinary.game.ag.ai.sequence

(defclass ComboSequenceAI (SequenceAI)
  ())

    
(defun ComboSequenceAI.jnew_3 (l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'ComboSequenceAI)))
    (ComboSequenceAI.jinit_3 this l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
    this))

(defun ComboSequenceAI.jinit_3 (this l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SequenceAI" 3 this l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput) nil)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this ComboSequenceAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_artificialIntelligenceInterfaceArray l_size l_index)
    (cl-block jreturn
        (setf l_artificialIntelligenceInterfaceArray (jm_getArtificialIntelligenceInterface_0 this))
        (setf l_size (length l_artificialIntelligenceInterfaceArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_setIndex_1 this l_index)
            (JR.superCall (quote SequenceAI) (function jm_processAI_1) this l_allBinaryLayerManager))
                (setf l_index (JR.i32 (+ l_index 1))))))))))
(JR.inheritStatics "ComboSequenceAI" "SequenceAI")


(JR.classPackage "ComboSequenceAI" "org.allbinary.game.ag.ai.sequence")

