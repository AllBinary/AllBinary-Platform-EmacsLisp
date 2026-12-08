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

(defclass InputProbability (JObject)
  ((f_likelyhoodIntegerArray :initform nil)
   (f_repeatLikelyhoodIntegerArray :initform nil)
   (f_max :initform 0)
   (f_timeDelayHelper :initform nil)))

(defvar InputProbability.jcell_INPUT_PROBABILITY :jnone)
(defun InputProbability.jstatic_INPUT_PROBABILITY ()
  (when (eq InputProbability.jcell_INPUT_PROBABILITY :jnone) (setq InputProbability.jcell_INPUT_PROBABILITY nil) (setq InputProbability.jcell_INPUT_PROBABILITY (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0)))
  InputProbability.jcell_INPUT_PROBABILITY)
(defun InputProbability.jset_INPUT_PROBABILITY (value) (setq InputProbability.jcell_INPUT_PROBABILITY value))
(gv-define-simple-setter InputProbability.jstatic_INPUT_PROBABILITY InputProbability.jset_INPUT_PROBABILITY)

    
(defun InputProbability.jnew_4 (l_likelyhoodIntegerArray l_repeatLikelyhoodIntegerArray l_max l_timeDelayHelper)
  (let ((this (make-instance 'InputProbability)))
    (InputProbability.jinit_4 this l_likelyhoodIntegerArray l_repeatLikelyhoodIntegerArray l_max l_timeDelayHelper)
    this))

(defun InputProbability.jinit_4 (this l_likelyhoodIntegerArray l_repeatLikelyhoodIntegerArray l_max l_timeDelayHelper)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_likelyhoodIntegerArray) l_likelyhoodIntegerArray)
        (setf (JR.lexicalField this 'f_repeatLikelyhoodIntegerArray) l_repeatLikelyhoodIntegerArray)
        (setf (JR.lexicalField this 'f_max) l_max)
        (setf (JR.lexicalField this 'f_timeDelayHelper) l_timeDelayHelper)))
  this)

    
(unless (fboundp 'jm_getLikelyhoodIntegerArray_0) (cl-defgeneric jm_getLikelyhoodIntegerArray_0 (this)))
(cl-defmethod jm_getLikelyhoodIntegerArray_0 ((this InputProbability))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_likelyhoodIntegerArray)))))

    
(unless (fboundp 'jm_getRepeatLikelyhoodIntegerArray_0) (cl-defgeneric jm_getRepeatLikelyhoodIntegerArray_0 (this)))
(cl-defmethod jm_getRepeatLikelyhoodIntegerArray_0 ((this InputProbability))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_repeatLikelyhoodIntegerArray)))))

    
(unless (fboundp 'jm_getMax_0) (cl-defgeneric jm_getMax_0 (this)))
(cl-defmethod jm_getMax_0 ((this InputProbability))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_max)))))

    
(unless (fboundp 'jm_getTimeDelayHelper_0) (cl-defgeneric jm_getTimeDelayHelper_0 (this)))
(cl-defmethod jm_getTimeDelayHelper_0 ((this InputProbability))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeDelayHelper)))))

    
(unless (fboundp 'jm_toHashtable_0) (cl-defgeneric jm_toHashtable_0 (this)))
(cl-defmethod jm_toHashtable_0 ((this InputProbability))
  (let (l_hashtable)
    (cl-block jreturn
        (setf l_hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashtable (InputProbability.jstatic_INPUT_PROBABILITY) this)
        (cl-return-from jreturn l_hashtable))))


(JR.classPackage "InputProbability" "org.allbinary.game.ag.ai")

