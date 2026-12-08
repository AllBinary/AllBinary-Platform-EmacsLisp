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

(defclass NumberOnOwnGroupSequenceAI (SequenceAI)
  ((f_numberOnSameTeam :initform nil)))

    
(defun NumberOnOwnGroupSequenceAI.jnew_4 (l_numberOnSameTeam l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'NumberOnOwnGroupSequenceAI)))
    (NumberOnOwnGroupSequenceAI.jinit_4 this l_numberOnSameTeam l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
    this))

(defun NumberOnOwnGroupSequenceAI.jinit_4 (this l_numberOnSameTeam l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SequenceAI" 3 this l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
     nil)
        (setf (JR.lexicalField this 'f_numberOnSameTeam) l_numberOnSameTeam)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this NumberOnOwnGroupSequenceAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_layerInterface l_index l_size)
    (cl-block jreturn
        (setf l_layerInterface (jm_getOwnerLayerInterface_0 this))
        (setf l_index (jm_getIndex_0 this))
        (if (> (length (JR.lexicalField this 'f_numberOnSameTeam)) l_index)
            (progn
            (setf l_size (jm_getGroupSizeFromInterface_1 (GroupLayerManagerListener.jm_getInstance_0) l_layerInterface))
            (if (> (jm_intValue_0 (aref (JR.lexicalField this 'f_numberOnSameTeam) l_index)) l_size)
                (progn
                (jm_next_0 this)))))
        (JR.superCall (quote SequenceAI) (function jm_processAI_1) this l_allBinaryLayerManager)))))
(JR.inheritStatics "NumberOnOwnGroupSequenceAI" "SequenceAI")


(JR.classPackage "NumberOnOwnGroupSequenceAI" "org.allbinary.game.ag.ai")

