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

(defclass KeyPressesAI (BasicAI)
  ((f_on :initform nil)
   (f_keys :initform nil)))

    
(defun KeyPressesAI.jnew_3 (l_hashtable l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'KeyPressesAI)))
    (KeyPressesAI.jinit_3 this l_hashtable l_ownerLayerInterface l_gameInput)
    this))

(defun KeyPressesAI.jinit_3 (this l_hashtable l_ownerLayerInterface l_gameInput)
  (let (l_objectArray l_size l_index)
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
    (setf (slot-value this 'f_on) t)
     nil)
        (setf (JR.lexicalField this 'f_keys) (JR.newArray nil (jm_size_0 l_hashtable)))
        (setf l_objectArray (jm_getKeysAsArray_1 (HashtableUtil.jm_getInstance_0) l_hashtable))
        (setf l_size (length l_objectArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_keys) l_index) (jm_get_1 l_hashtable (aref l_objectArray l_index))))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this KeyPressesAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_index)
    (cl-block jreturn
        (if (JR.lexicalField this 'f_on)
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_keys)))
                    (cl-block jcontinue
                (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (jm_intValue_0 (aref (JR.lexicalField this 'f_keys) l_index))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))))))

    
(unless (fboundp 'jm_toggle_0) (cl-defgeneric jm_toggle_0 (this)))
(cl-defmethod jm_toggle_0 ((this KeyPressesAI))
  (let ()
    (cl-block jreturn
        (if (jm_isOn_0 this)
            (progn
            (jm_setOn_1 this nil))
            (progn
            (jm_setOn_1 this t))))))

    
(unless (fboundp 'jm_disable_0) (cl-defgeneric jm_disable_0 (this)))
(cl-defmethod jm_disable_0 ((this KeyPressesAI))
  (let ()
    (cl-block jreturn
        (jm_setOn_1 this nil))))

    
(unless (fboundp 'jm_enable_0) (cl-defgeneric jm_enable_0 (this)))
(cl-defmethod jm_enable_0 ((this KeyPressesAI))
  (let ()
    (cl-block jreturn
        (jm_setOn_1 this t))))

    
(unless (fboundp 'jm_setOn_1) (cl-defgeneric jm_setOn_1 (this p1)))
(cl-defmethod jm_setOn_1 ((this KeyPressesAI) l_on)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_on) l_on))))

    
(unless (fboundp 'jm_isOn_0) (cl-defgeneric jm_isOn_0 (this)))
(cl-defmethod jm_isOn_0 ((this KeyPressesAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_on)))))
(JR.inheritStatics "KeyPressesAI" "BasicAI")


(JR.classPackage "KeyPressesAI" "org.allbinary.game.ag.ai")

