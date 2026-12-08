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

(defclass BasicProbabilityAIDataFactory (JObject)
  ())

(defun BasicProbabilityAIDataFactory.jnew_0 ()
  (let ((this (make-instance 'BasicProbabilityAIDataFactory)))
    (BasicProbabilityAIDataFactory.jinit_0 this)
    this))

(defun BasicProbabilityAIDataFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this BasicProbabilityAIDataFactory))
  (let (l_likelyhoodIntegerArray l_smallIntegerSingletonFactory l_repeatLikelyhoodIntegerArray l_inputProbability)
    (cl-block jreturn
        (setf l_likelyhoodIntegerArray (JR.newArray nil (JR.i32 (+ (Canvas.jstatic_KEY_NUM9) 1)) 2))
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_UP)) 0) (jm_getAt_1 l_smallIntegerSingletonFactory 0))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_UP)) 1) (jm_getAt_1 l_smallIntegerSingletonFactory 10))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_DOWN)) 0) (jm_getAt_1 l_smallIntegerSingletonFactory 10))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_DOWN)) 1) (jm_getAt_1 l_smallIntegerSingletonFactory 14))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_LEFT)) 0) (jm_getAt_1 l_smallIntegerSingletonFactory 14))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_LEFT)) 1) (jm_getAt_1 l_smallIntegerSingletonFactory 18))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_RIGHT)) 0) (jm_getAt_1 l_smallIntegerSingletonFactory 18))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_RIGHT)) 1) (jm_getAt_1 l_smallIntegerSingletonFactory 22))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_KEY_NUM7)) 0) (jm_getAt_1 l_smallIntegerSingletonFactory 22))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_KEY_NUM7)) 1) (jm_getAt_1 l_smallIntegerSingletonFactory 26))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_KEY_NUM9)) 0) (jm_getAt_1 l_smallIntegerSingletonFactory 26))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_KEY_NUM9)) 1) (jm_getAt_1 l_smallIntegerSingletonFactory 30))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_KEY_NUM1)) 0) (jm_getAt_1 l_smallIntegerSingletonFactory 30))
        (setf (aref (aref l_likelyhoodIntegerArray (Canvas.jstatic_KEY_NUM1)) 1) (jm_getAt_1 l_smallIntegerSingletonFactory 40))
        (setf l_repeatLikelyhoodIntegerArray (JR.newArray nil (JR.i32 (+ (Canvas.jstatic_KEY_NUM9) 1))))
        (setf (aref l_repeatLikelyhoodIntegerArray (Canvas.jstatic_UP)) (jm_getAt_1 l_smallIntegerSingletonFactory 0))
        (setf (aref l_repeatLikelyhoodIntegerArray (Canvas.jstatic_DOWN)) (jm_getAt_1 l_smallIntegerSingletonFactory 0))
        (setf (aref l_repeatLikelyhoodIntegerArray (Canvas.jstatic_LEFT)) (jm_getAt_1 l_smallIntegerSingletonFactory 0))
        (setf (aref l_repeatLikelyhoodIntegerArray (Canvas.jstatic_RIGHT)) (jm_getAt_1 l_smallIntegerSingletonFactory 0))
        (setf (aref l_repeatLikelyhoodIntegerArray (Canvas.jstatic_KEY_NUM7)) (jm_getAt_1 l_smallIntegerSingletonFactory 0))
        (setf (aref l_repeatLikelyhoodIntegerArray (Canvas.jstatic_KEY_NUM9)) (jm_getAt_1 l_smallIntegerSingletonFactory 0))
        (setf (aref l_repeatLikelyhoodIntegerArray (Canvas.jstatic_KEY_NUM1)) (jm_getAt_1 l_smallIntegerSingletonFactory 10))
        (setf l_inputProbability (InputProbability.jnew_4 l_likelyhoodIntegerArray l_repeatLikelyhoodIntegerArray 42 (NoTimeDelayHelper.jstatic_SINGLETON)))
        (cl-return-from jreturn (jm_toHashtable_0 l_inputProbability)))))


(JR.classPackage "BasicProbabilityAIDataFactory" "org.allbinary.game.ag.ai")

