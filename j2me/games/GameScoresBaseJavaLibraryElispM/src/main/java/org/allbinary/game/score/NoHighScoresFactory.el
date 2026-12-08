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
;;;; package org.allbinary.game.score

(defclass NoHighScoresFactory (HighScoresBase)
  ((f_logUtil :initform nil)
   (f_NO_HIGH_SCORES :initform nil)))

(defvar NoHighScoresFactory.jcell_instance :jnone)
(defun NoHighScoresFactory.jstatic_instance ()
  (when (eq NoHighScoresFactory.jcell_instance :jnone) (setq NoHighScoresFactory.jcell_instance nil) (setq NoHighScoresFactory.jcell_instance (NoHighScoresFactory.jnew_0)))
  NoHighScoresFactory.jcell_instance)
(defun NoHighScoresFactory.jset_instance (value) (setq NoHighScoresFactory.jcell_instance value))
(gv-define-simple-setter NoHighScoresFactory.jstatic_instance NoHighScoresFactory.jset_instance)

    
(defun NoHighScoresFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoHighScoresFactory.jstatic_instance)))))

    
(defun NoHighScoresFactory.jnew_0 ()
  (let ((this (make-instance 'NoHighScoresFactory)))
    (NoHighScoresFactory.jinit_0 this)
    this))

(defun NoHighScoresFactory.jinit_0 (this)
  (JR.superInit "HighScoresBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_NO_HIGH_SCORES) (JR.newArray nil 0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_fetchHighScores_2) (cl-defgeneric jm_fetchHighScores_2 (this p1 p2)))
(cl-defmethod jm_fetchHighScores_2 ((this NoHighScoresFactory) l_gameInfo l_highScoresResultsListener)
  (if (or (and l_gameInfo (with-no-warnings (cl-next-method-p)) (cl-find-class 'GameInfo) (not (JR.instanceOf l_gameInfo 'GameInfo)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Getting No HighScores" this "fetchHighScores")
        (jm_setHighScoresArray_1 l_highScoresResultsListener (JR.lexicalField this 'f_NO_HIGH_SCORES))))))

    
(unless (fboundp 'jm_createHighScoresHelper_0) (cl-defgeneric jm_createHighScoresHelper_0 (this)))
(cl-defmethod jm_createHighScoresHelper_0 ((this NoHighScoresFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HighScoresHelperBase.jnew_0)))))
(JR.inheritStatics "NoHighScoresFactory" "HighScoresBase")


(JR.classPackage "NoHighScoresFactory" "org.allbinary.game.score")

