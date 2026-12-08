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

(defclass HighScoresBase (JObject)
  ((f_commonStrings :initform nil)))

(JR.registerInterfaces (quote HighScoresBase) (quote (HighScoresFactoryInterface )))

    
(defun HighScoresBase.jnew_0 ()
  (let ((this (make-instance 'HighScoresBase)))
    (HighScoresBase.jinit_0 this)
    this))

(defun HighScoresBase.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_fetchHighScores_2) (cl-defgeneric jm_fetchHighScores_2 (this p1 p2)))
(cl-defmethod jm_fetchHighScores_2 ((this HighScoresBase) l_gameInfo l_highScoresResultsListener)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_fetchHighScoresPreload_3) (cl-defgeneric jm_fetchHighScoresPreload_3 (this p1 p2 p3)))
(cl-defmethod jm_fetchHighScoresPreload_3 ((this HighScoresBase) l_gameInfo l_highScoresResultsListener l_preload)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_createHighScoresHelper_0) (cl-defgeneric jm_createHighScoresHelper_0 (this)))
(cl-defmethod jm_createHighScoresHelper_0 ((this HighScoresBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "HighScoresBase" "HighScoresFactoryInterface")


(JR.classPackage "HighScoresBase" "org.allbinary.game.score")

