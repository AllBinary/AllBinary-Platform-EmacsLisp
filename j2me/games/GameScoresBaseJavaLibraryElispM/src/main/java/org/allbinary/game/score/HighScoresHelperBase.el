;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass HighScoresHelperBase (JObject)
  ((f_logUtil :initform nil)
   (f_highScoresArrayP :initform nil)))

(JR.registerInterfaces (quote HighScoresHelperBase) (quote (HighScoresHelperBaseInterface )))

(defun HighScoresHelperBase.jnew_0 ()
  (let ((this (make-instance 'HighScoresHelperBase)))
    (HighScoresHelperBase.jinit_0 this)
    this))

(defun HighScoresHelperBase.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_highScoresArrayP) (slot-value (LastFetchHighScoresFactory.jm_getInstance_0) 'f_highScoresArray))
  this)

    
(unless (fboundp 'jm_setHighScoresArray_1) (cl-defgeneric jm_setHighScoresArray_1 (this p1)))
(cl-defmethod jm_setHighScoresArray_1 ((this HighScoresHelperBase) l_highScoresArrayP)
  (let (l_commonStrings)
    (cl-block jreturn
        (if (not (null l_highScoresArrayP))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value l_commonStrings 'f_START)) (length l_highScoresArrayP))) this "setHighScoresArray"))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this "setHighScoresArray")))
        (setf (JR.lexicalField this 'f_highScoresArrayP) l_highScoresArrayP))))

    
(unless (fboundp 'jm_getNextHighScores_0) (cl-defgeneric jm_getNextHighScores_0 (this)))
(cl-defmethod jm_getNextHighScores_0 ((this HighScoresHelperBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullHighScoresSingletonFactory.jm_getInstance_0)))))

    
(unless (fboundp 'jm_isAnyHighScores_0) (cl-defgeneric jm_isAnyHighScores_0 (this)))
(cl-defmethod jm_isAnyHighScores_0 ((this HighScoresHelperBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setSelectedHighScores_1) (cl-defgeneric jm_setSelectedHighScores_1 (this p1)))
(cl-defmethod jm_setSelectedHighScores_1 ((this HighScoresHelperBase) l_selectedHighScores)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSelectedHighScores_0) (cl-defgeneric jm_getSelectedHighScores_0 (this)))
(cl-defmethod jm_getSelectedHighScores_0 ((this HighScoresHelperBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullHighScoresSingletonFactory.jm_getInstance_0)))))

    
(unless (fboundp 'jm_getHighScoresArray_0) (cl-defgeneric jm_getHighScoresArray_0 (this)))
(cl-defmethod jm_getHighScoresArray_0 ((this HighScoresHelperBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_highScoresArrayP)))))

    
(unless (fboundp 'jm_selectHighScores_0) (cl-defgeneric jm_selectHighScores_0 (this)))
(cl-defmethod jm_selectHighScores_0 ((this HighScoresHelperBase))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "HighScoresHelperBase" "HighScoresHelperBaseInterface")


(JR.classPackage "HighScoresHelperBase" "org.allbinary.game.score")

