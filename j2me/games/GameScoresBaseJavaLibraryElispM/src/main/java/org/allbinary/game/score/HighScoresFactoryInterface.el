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

(defclass HighScoresFactoryInterface (JObject)
  ())

(defun HighScoresFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'HighScoresFactoryInterface)))
    (HighScoresFactoryInterface.jinit_0 this)
    this))

(defun HighScoresFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_fetchHighScores_2) (cl-defgeneric jm_fetchHighScores_2 (this p1 p2)))
(cl-defmethod jm_fetchHighScores_2 ((this HighScoresFactoryInterface) l_gameInfo l_highScoresResultsListener)
  (JR.throw (JR.newException "AbstractMethodError" "fetchHighScores")))

    
(unless (fboundp 'jm_fetchHighScoresPreload_3) (cl-defgeneric jm_fetchHighScoresPreload_3 (this p1 p2 p3)))
(cl-defmethod jm_fetchHighScoresPreload_3 ((this HighScoresFactoryInterface) l_gameInfo l_highScoresResultsListener l_preload)
  (JR.throw (JR.newException "AbstractMethodError" "fetchHighScoresPreload")))

    
(unless (fboundp 'jm_createHighScoresHelper_0) (cl-defgeneric jm_createHighScoresHelper_0 (this)))
(cl-defmethod jm_createHighScoresHelper_0 ((this HighScoresFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "createHighScoresHelper")))


(JR.classPackage "HighScoresFactoryInterface" "org.allbinary.game.score")

