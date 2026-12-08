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
;;;; package org.allbinary.business.time.created

(defclass TimeCreated (Time)
  ())

    
(defun TimeCreated.jnew_1 (l_time)
  (let ((this (make-instance 'TimeCreated)))
    (TimeCreated.jinit_1 this l_time)
    this))

(defun TimeCreated.jinit_1 (this l_time)
  (JR.overload (list
    (list (function TimeCreated.jinit_1__1) (list "?" "S"))
    (list (function TimeCreated.jinit_1__2) (list "?" "J"))) this l_time))

(defun TimeCreated.jinit_1__1 (this l_time)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Time" 1 this (Long.jm_parseLong_1 l_time)) nil)))
  this)

    
(defun TimeCreated.jinit_1__2 (this l_time)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Time" 1 this l_time) nil)))
  this)
(JR.inheritStatics "TimeCreated" "Time")


(JR.classPackage "TimeCreated" "org.allbinary.business.time.created")

