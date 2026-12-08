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

(defclass SequenceAI (ArrayAI)
  ((f_index :initform 0)))

(defvar SequenceAI.jcell_SEQUENCE_AI :jnone)
(defun SequenceAI.jstatic_SEQUENCE_AI ()
  (when (eq SequenceAI.jcell_SEQUENCE_AI :jnone) (setq SequenceAI.jcell_SEQUENCE_AI nil) (setq SequenceAI.jcell_SEQUENCE_AI "Sequence AI"))
  SequenceAI.jcell_SEQUENCE_AI)
(defun SequenceAI.jset_SEQUENCE_AI (value) (setq SequenceAI.jcell_SEQUENCE_AI value))
(gv-define-simple-setter SequenceAI.jstatic_SEQUENCE_AI SequenceAI.jset_SEQUENCE_AI)

    
(defun SequenceAI.jnew_3 (l_artificialIntelligenceInterfaceArray l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'SequenceAI)))
    (SequenceAI.jinit_3 this l_artificialIntelligenceInterfaceArray l_ownerLayerInterface l_gameInput)
    this))

(defun SequenceAI.jinit_3 (this l_artificialIntelligenceInterfaceArray l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ArrayAI" 3 this l_artificialIntelligenceInterfaceArray l_ownerLayerInterface l_gameInput)
     nil)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this SequenceAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_processAI_1 (aref (jm_getArtificialIntelligenceInterface_0 this) (JR.lexicalField this 'f_index)) l_allBinaryLayerManager)))))

    
(unless (fboundp 'jm_next_0) (cl-defgeneric jm_next_0 (this)))
(cl-defmethod jm_next_0 ((this SequenceAI))
  (let (l_artificialIntelligenceInterface l_artificialIntelligenceTransitionInterface)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_index) (JR.i32 (+ (JR.lexicalField this 'f_index) 1)))
        (setf l_artificialIntelligenceInterface (jm_getSelectedArtificialIntelligenceInterface_0 this))
        (if (= (jm_getId_0 l_artificialIntelligenceInterface) (ArtificialIntelligence.jstatic_AI_ID))
            (progn
            (setf l_artificialIntelligenceTransitionInterface l_artificialIntelligenceInterface)
            (jm_transition_0 l_artificialIntelligenceTransitionInterface))))))

    
(unless (fboundp 'jm_getIndex_0) (cl-defgeneric jm_getIndex_0 (this)))
(cl-defmethod jm_getIndex_0 ((this SequenceAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_index)))))

    
(unless (fboundp 'jm_setIndex_1) (cl-defgeneric jm_setIndex_1 (this p1)))
(cl-defmethod jm_setIndex_1 ((this SequenceAI) l_index)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_index) l_index))))

    
(unless (fboundp 'jm_getSelectedArtificialIntelligenceInterface_0) (cl-defgeneric jm_getSelectedArtificialIntelligenceInterface_0 (this)))
(cl-defmethod jm_getSelectedArtificialIntelligenceInterface_0 ((this SequenceAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (jm_getArtificialIntelligenceInterface_0 this) (JR.lexicalField this 'f_index))))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this SequenceAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SequenceAI.jstatic_SEQUENCE_AI)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this SequenceAI))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.superCall (quote ArrayAI) (function jm_toString_0) this))
        (jm_append_1 l_stringBuffer " Selected AI: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getSelectedArtificialIntelligenceInterface_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "SequenceAI" "ArrayAI")


(JR.classPackage "SequenceAI" "org.allbinary.game.ag.ai.sequence")

