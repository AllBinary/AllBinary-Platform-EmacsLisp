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

(defclass NumberLayersSequenceAI (SequenceAI)
  ((f_numberOfLayersLeft :initform 0)))

    
(defun NumberLayersSequenceAI.jnew_4 (l_numberOfEnemiesLeft l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'NumberLayersSequenceAI)))
    (NumberLayersSequenceAI.jinit_4 this l_numberOfEnemiesLeft l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
    this))

(defun NumberLayersSequenceAI.jinit_4 (this l_numberOfEnemiesLeft l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SequenceAI" 3 this l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
     nil)
        (setf (JR.lexicalField this 'f_numberOfLayersLeft) l_numberOfEnemiesLeft)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this NumberLayersSequenceAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (= (jm_getIndex_0 this) 0)
            (progn
            (if (< (jm_getSize_0 l_allBinaryLayerManager) (JR.lexicalField this 'f_numberOfLayersLeft))
                (progn
                (jm_setIndex_1 this 1)))))
        (JR.superCall (quote SequenceAI) (function jm_processAI_1) this l_allBinaryLayerManager)))))
(JR.inheritStatics "NumberLayersSequenceAI" "SequenceAI")


(JR.classPackage "NumberLayersSequenceAI" "org.allbinary.game.ag.ai.sequence")

