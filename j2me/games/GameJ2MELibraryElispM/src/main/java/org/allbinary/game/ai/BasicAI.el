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
;;;; package org.allbinary.game.ai

(defclass BasicAI (ArtificialIntelligence)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_gameKeyEventFactory :initform nil)
   (f_ownerLayerInterface :initform nil)
   (f_gameInput :initform nil)
   (f_lastKey :initform 0)))

(JR.registerInterfaces (quote BasicAI) (quote (GameKeyEventSourceInterface )))

(defvar BasicAI.jcell_AI_VISITOR :jnone)
(defun BasicAI.jstatic_AI_VISITOR ()
  (when (eq BasicAI.jcell_AI_VISITOR :jnone) (setq BasicAI.jcell_AI_VISITOR nil) (setq BasicAI.jcell_AI_VISITOR (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 2)))
  BasicAI.jcell_AI_VISITOR)
(defun BasicAI.jset_AI_VISITOR (value) (setq BasicAI.jcell_AI_VISITOR value))
(gv-define-simple-setter BasicAI.jstatic_AI_VISITOR BasicAI.jset_AI_VISITOR)

(defvar BasicAI.jcell_ID :jnone)
(defun BasicAI.jstatic_ID ()
  (when (eq BasicAI.jcell_ID :jnone) (setq BasicAI.jcell_ID nil) (setq BasicAI.jcell_ID (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 1)))
  BasicAI.jcell_ID)
(defun BasicAI.jset_ID (value) (setq BasicAI.jcell_ID value))
(gv-define-simple-setter BasicAI.jstatic_ID BasicAI.jset_ID)

    
(defun BasicAI.jnew_2 (l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'BasicAI)))
    (BasicAI.jinit_2 this l_ownerLayerInterface l_gameInput)
    this))

(defun BasicAI.jinit_2 (this l_ownerLayerInterface l_gameInput)
  (JR.superInit "ArtificialIntelligence" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gameKeyEventFactory) (GameKeyEventFactory.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_lastKey) (JR.i32 (- 1)))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ownerLayerInterface) l_ownerLayerInterface)
        (setf (JR.lexicalField this 'f_gameInput) l_gameInput)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this BasicAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED)))))))

    
(unless (fboundp 'jm_processKeyAI_1) (cl-defgeneric jm_processKeyAI_1 (this p1)))
(cl-defmethod jm_processKeyAI_1 ((this BasicAI) l_key)
  (let ()
    (cl-block jreturn
        (if (/= l_key (JR.i32 (- 1)))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_gameInput) (jm_getInstanceForKey_2 (JR.lexicalField this 'f_gameKeyEventFactory) this l_key)))))))

    
(unless (fboundp 'jm_setLastKey_1) (cl-defgeneric jm_setLastKey_1 (this p1)))
(cl-defmethod jm_setLastKey_1 ((this BasicAI) l_lastKey)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lastKey) l_lastKey))))

    
(unless (fboundp 'jm_getLastKey_0) (cl-defgeneric jm_getLastKey_0 (this)))
(cl-defmethod jm_getLastKey_0 ((this BasicAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastKey)))))

    
(unless (fboundp 'jm_getOwnerLayerInterface_0) (cl-defgeneric jm_getOwnerLayerInterface_0 (this)))
(cl-defmethod jm_getOwnerLayerInterface_0 ((this BasicAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ownerLayerInterface)))))

    
(unless (fboundp 'jm_getGameInput_0) (cl-defgeneric jm_getGameInput_0 (this)))
(cl-defmethod jm_getGameInput_0 ((this BasicAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameInput)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BasicAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.className this)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicAI))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (jm_getName_0 this))
        (jm_append_1 l_stringBuffer " LastKey: ")
        (jm_append_1 l_stringBuffer (CanvasUtil.jm_getKeyName_1 (jm_getLastKey_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getSourceId_0) (cl-defgeneric jm_getSourceId_0 (this)))
(cl-defmethod jm_getSourceId_0 ((this BasicAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 1))))
(JR.inheritStatics "BasicAI" "ArtificialIntelligence")
(JR.inheritStatics "BasicAI" "GameKeyEventSourceInterface")


(JR.classPackage "BasicAI" "org.allbinary.game.ai")

