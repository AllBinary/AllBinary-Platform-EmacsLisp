;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.score

(defclass BasicHighScoresFactory (HighScoresBase)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_highScoresArray :initform nil)
   (f_TOP :initform nil)
   (f_SCORES :initform nil)
   (f_PERSONAL_HIGH_SCORES :initform nil)
   (f_FETCH :initform nil)))

    
(defun BasicHighScoresFactory.jnew_2 (l_abeClientInformation l_softwareInformation)
  (let ((this (make-instance 'BasicHighScoresFactory)))
    (BasicHighScoresFactory.jinit_2 this l_abeClientInformation l_softwareInformation)
    this))

(defun BasicHighScoresFactory.jinit_2 (this l_abeClientInformation l_softwareInformation)
  (JR.superInit "HighScoresBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_highScoresArray) (JR.newArray nil 1))
    (setf (slot-value this 'f_TOP) "Top")
    (setf (slot-value this 'f_SCORES) "Scores")
    (setf (slot-value this 'f_PERSONAL_HIGH_SCORES) "Personal Top Scores")
    (setf (slot-value this 'f_FETCH) "fetchHighScores")
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)))
  this)

    
(unless (fboundp 'jm_fetchHighScores_2) (cl-defgeneric jm_fetchHighScores_2 (this p1 p2)))
(cl-defmethod jm_fetchHighScores_2 ((this BasicHighScoresFactory) l_gameInfo l_highScoresResultsListener)
  (if (or (and l_gameInfo (with-no-warnings (cl-next-method-p)) (cl-find-class 'GameInfo) (not (JR.instanceOf l_gameInfo 'GameInfo)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Getting Local HighScores" this (JR.lexicalField this 'f_FETCH))
        (jm_fetchHighScoresPreload_3 this l_gameInfo l_highScoresResultsListener t)))))

    
(unless (fboundp 'jm_fetchHighScoresPreload_3) (cl-defgeneric jm_fetchHighScoresPreload_3 (this p1 p2 p3)))
(cl-defmethod jm_fetchHighScoresPreload_3 ((this BasicHighScoresFactory) l_gameInfo l_highScoresResultsListener l_preload)
  (if (or (and l_gameInfo (with-no-warnings (cl-next-method-p)) (cl-find-class 'GameInfo) (not (JR.instanceOf l_gameInfo 'GameInfo)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (aref (JR.lexicalField this 'f_highScoresArray) 0) (RecordStoreHighScores.jm_getInstance_6 (JR.lexicalField this 'f_abeClientInformation) l_gameInfo (JR.lexicalField this 'f_TOP) (JR.lexicalField this 'f_PERSONAL_HIGH_SCORES) (JR.lexicalField this 'f_SCORES) (ScoreComparator.jnew_1 t)))
            (jm_setHighScoresArray_1 l_highScoresResultsListener (JR.lexicalField this 'f_highScoresArray))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_FETCH) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))

    
(unless (fboundp 'jm_createHighScoresHelper_0) (cl-defgeneric jm_createHighScoresHelper_0 (this)))
(cl-defmethod jm_createHighScoresHelper_0 ((this BasicHighScoresFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HighScoresHelper2.jnew_0)))))

    
(defun BasicHighScoresFactory.jm_loaded_1 (l_index2)
  (let ()
    (cl-block jreturn
        (if (>= l_index2 0)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))
(JR.inheritStatics "BasicHighScoresFactory" "HighScoresBase")


(JR.classPackage "BasicHighScoresFactory" "org.allbinary.game.score")

