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
;;;; package org.allbinary.game.ag.ai.tactical

(defclass BasicRandomAI (BasicAI)
  ((f_i_random :initform 0)
   (f_inputProbability :initform nil)
   (f_visitor :initform nil)
   (f_keyArray :initform nil)
   (f_myRandomFactory :initform nil)))

    
(defun BasicRandomAI.jnew_4 (l_ownerLayerInterface l_gameInput l_inputProbability l_visitor)
  (let ((this (make-instance 'BasicRandomAI)))
    (BasicRandomAI.jinit_4 this l_ownerLayerInterface l_gameInput l_inputProbability l_visitor)
    this))

(defun BasicRandomAI.jinit_4 (this l_ownerLayerInterface l_gameInput l_inputProbability l_visitor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
    (setf (slot-value this 'f_i_random) 0)
    
    
    (setf (slot-value this 'f_keyArray) (vector (Canvas.jstatic_UP) (Canvas.jstatic_DOWN) (Canvas.jstatic_LEFT) (Canvas.jstatic_RIGHT) (Canvas.jstatic_KEY_NUM1) (Canvas.jstatic_KEY_NUM7) (Canvas.jstatic_KEY_NUM9)))
    (setf (slot-value this 'f_myRandomFactory) (MyRandomFactory.jm_getInstance_0)) nil)
        (setf (JR.lexicalField this 'f_inputProbability) l_inputProbability)
        (setf (JR.lexicalField this 'f_visitor) l_visitor)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this BasicRandomAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_repeat l_repeatLikelyhoodIntegerArray l_likelyhoodIntegerArray l_size l_likelyhoodIntegerKeyArray l_key l_index)
    (cl-block jreturn
        (if (jm_isTime_1 (jm_getTimeDelayHelper_0 (JR.lexicalField this 'f_inputProbability)) (slot-value (GameTickTimeDelayHelperFactory.jm_getInstance_0) 'f_startTime))
            (progn
            (setf (JR.lexicalField this 'f_i_random) (jm_getAbsoluteNextInt_1 (JR.lexicalField this 'f_myRandomFactory) (jm_getMax_0 (JR.lexicalField this 'f_inputProbability))))
            (setf l_repeat nil)
            (setf l_repeatLikelyhoodIntegerArray (jm_getRepeatLikelyhoodIntegerArray_0 (JR.lexicalField this 'f_inputProbability)))
            (if (and (/= (jm_getLastKey_0 this) (JR.i32 (- 1))) (>= (jm_intValue_0 (aref l_repeatLikelyhoodIntegerArray (jm_getLastKey_0 this))) (JR.lexicalField this 'f_i_random)))
                (progn
                (setf l_repeat t)))
            (if (not l_repeat)
                (progn
                (setf l_likelyhoodIntegerArray (jm_getLikelyhoodIntegerArray_0 (JR.lexicalField this 'f_inputProbability)))
                (setf (JR.lexicalField this 'f_i_random) (jm_getAbsoluteNextInt_1 (JR.lexicalField this 'f_myRandomFactory) (jm_getMax_0 (JR.lexicalField this 'f_inputProbability))))
                (setf l_size (length (JR.lexicalField this 'f_keyArray)))
                (setf l_likelyhoodIntegerKeyArray nil)
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_key (aref (JR.lexicalField this 'f_keyArray) l_index))
                    (setf l_likelyhoodIntegerKeyArray (aref l_likelyhoodIntegerArray l_key))
                    (if (and (>= (length l_likelyhoodIntegerArray) l_key) (not (null (aref l_likelyhoodIntegerKeyArray 0))))
                        (progn
                        (if (and (>= (JR.lexicalField this 'f_i_random) (jm_intValue_0 (aref l_likelyhoodIntegerKeyArray 0))) (< (JR.lexicalField this 'f_i_random) (jm_intValue_0 (aref l_likelyhoodIntegerKeyArray 1))))
                            (progn
                            (jm_setLastKey_1 this l_key)
                            (cl-return-from jbreak))))))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (jm_visit_1 (JR.lexicalField this 'f_visitor) this)))))))
(JR.inheritStatics "BasicRandomAI" "BasicAI")


(JR.classPackage "BasicRandomAI" "org.allbinary.game.ag.ai.tactical")

