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

(defclass HighScoresHelperBaseInterface (JObject)
  ())

(JR.registerInterfaces (quote HighScoresHelperBaseInterface) (quote (HighScoresResultsListener )))

(defun HighScoresHelperBaseInterface.jnew_0 ()
  (let ((this (make-instance 'HighScoresHelperBaseInterface)))
    (HighScoresHelperBaseInterface.jinit_0 this)
    this))

(defun HighScoresHelperBaseInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setSelectedHighScores_1) (cl-defgeneric jm_setSelectedHighScores_1 (this p1)))
(cl-defmethod jm_setSelectedHighScores_1 ((this HighScoresHelperBaseInterface) l_selectedHighScores)
  (JR.throw (JR.newException "AbstractMethodError" "setSelectedHighScores")))

    
(unless (fboundp 'jm_getHighScoresArray_0) (cl-defgeneric jm_getHighScoresArray_0 (this)))
(cl-defmethod jm_getHighScoresArray_0 ((this HighScoresHelperBaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHighScoresArray")))

    
(unless (fboundp 'jm_getSelectedHighScores_0) (cl-defgeneric jm_getSelectedHighScores_0 (this)))
(cl-defmethod jm_getSelectedHighScores_0 ((this HighScoresHelperBaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSelectedHighScores")))
(JR.inheritStatics "HighScoresHelperBaseInterface" "HighScoresResultsListener")


(JR.classPackage "HighScoresHelperBaseInterface" "org.allbinary.game.score")

