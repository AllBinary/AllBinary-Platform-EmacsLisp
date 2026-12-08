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

(defclass MultiKeyPressesAI (KeyPressesAI)
  ((f_toggleTimeHelper :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)))

    
(defun MultiKeyPressesAI.jnew_3 (l_hashtable l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'MultiKeyPressesAI)))
    (MultiKeyPressesAI.jinit_3 this l_hashtable l_ownerLayerInterface l_gameInput)
    this))

(defun MultiKeyPressesAI.jinit_3 (this l_hashtable l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "KeyPressesAI" 3 this l_hashtable l_ownerLayerInterface l_gameInput)
    (setf (slot-value this 'f_toggleTimeHelper) (TimeDelayHelper.jnew_1 600))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0)) nil)
        (jm_update_0 this)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this MultiKeyPressesAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this MultiKeyPressesAI))
  (let (l_gameInput l_keys l_size l_key l_index)
    (cl-block jreturn
        (setf l_gameInput (jm_getGameInput_0 this))
        (setf l_keys (JR.lexicalField this 'f_keys))
        (setf l_size (length l_keys))
        (if (jm_isOn_0 this)
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_key (jm_intValue_0 (aref l_keys l_index)))
                (if (/= l_key (JR.i32 (- 1)))
                    (progn
                    (jm_add_1 l_gameInput (jm_getInstanceForKey_2 (JR.lexicalField this 'f_gameKeyEventFactory) this l_key)))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_key (jm_intValue_0 (aref l_keys l_index)))
                (if (/= l_key (JR.i32 (- 1)))
                    (progn
                    (jm_addForRemoval_1 l_gameInput (jm_getInstanceForKey_2 (JR.lexicalField this 'f_gameKeyEventFactory) this l_key)))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))))))

    
(unless (fboundp 'jm_toggle_0) (cl-defgeneric jm_toggle_0 (this)))
(cl-defmethod jm_toggle_0 ((this MultiKeyPressesAI))
  (let ()
    (cl-block jreturn
        (if (jm_isTime_1 (JR.lexicalField this 'f_toggleTimeHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))
            (progn
            (JR.superCall (quote KeyPressesAI) (function jm_toggle_0) this)
            (jm_update_0 this))))))

    
(unless (fboundp 'jm_disable_0) (cl-defgeneric jm_disable_0 (this)))
(cl-defmethod jm_disable_0 ((this MultiKeyPressesAI))
  (let ()
    (cl-block jreturn
        (if (jm_isTime_1 (JR.lexicalField this 'f_toggleTimeHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))
            (progn
            (JR.superCall (quote KeyPressesAI) (function jm_disable_0) this)
            (jm_update_0 this))))))

    
(unless (fboundp 'jm_enable_0) (cl-defgeneric jm_enable_0 (this)))
(cl-defmethod jm_enable_0 ((this MultiKeyPressesAI))
  (let ()
    (cl-block jreturn
        (if (jm_isTime_1 (JR.lexicalField this 'f_toggleTimeHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))
            (progn
            (JR.superCall (quote KeyPressesAI) (function jm_enable_0) this)
            (jm_update_0 this))))))
(JR.inheritStatics "MultiKeyPressesAI" "KeyPressesAI")


(JR.classPackage "MultiKeyPressesAI" "org.allbinary.game.ag.ai")

