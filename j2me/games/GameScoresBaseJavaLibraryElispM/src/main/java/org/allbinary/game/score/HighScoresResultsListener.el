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

(defclass HighScoresResultsListener (JObject)
  ())

(defun HighScoresResultsListener.jnew_0 ()
  (let ((this (make-instance 'HighScoresResultsListener)))
    (HighScoresResultsListener.jinit_0 this)
    this))

(defun HighScoresResultsListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setHighScoresArray_1) (cl-defgeneric jm_setHighScoresArray_1 (this p1)))
(cl-defmethod jm_setHighScoresArray_1 ((this HighScoresResultsListener) l_highScoresArrayP)
  (JR.throw (JR.newException "AbstractMethodError" "setHighScoresArray")))


(JR.classPackage "HighScoresResultsListener" "org.allbinary.game.score")

