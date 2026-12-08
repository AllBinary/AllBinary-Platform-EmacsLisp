;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.configuration.persistance

(defclass NullRecordFilter (JObject)
  ())

(JR.registerInterfaces (quote NullRecordFilter) (quote (RecordFilter )))

(defvar NullRecordFilter.jcell_NULL_RECORD_FILTER :jnone)
(defun NullRecordFilter.jstatic_NULL_RECORD_FILTER ()
  (when (eq NullRecordFilter.jcell_NULL_RECORD_FILTER :jnone) (setq NullRecordFilter.jcell_NULL_RECORD_FILTER nil) (setq NullRecordFilter.jcell_NULL_RECORD_FILTER (NullRecordFilter.jnew_0)))
  NullRecordFilter.jcell_NULL_RECORD_FILTER)
(defun NullRecordFilter.jset_NULL_RECORD_FILTER (value) (setq NullRecordFilter.jcell_NULL_RECORD_FILTER value))
(gv-define-simple-setter NullRecordFilter.jstatic_NULL_RECORD_FILTER NullRecordFilter.jset_NULL_RECORD_FILTER)

(defun NullRecordFilter.jnew_0 ()
  (let ((this (make-instance 'NullRecordFilter)))
    (NullRecordFilter.jinit_0 this)
    this))

(defun NullRecordFilter.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_matches_1) (cl-defgeneric jm_matches_1 (this p1)))
(cl-defmethod jm_matches_1 ((this NullRecordFilter) l_candidate)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))
(JR.inheritStatics "NullRecordFilter" "RecordFilter")


(JR.classPackage "NullRecordFilter" "org.allbinary.game.configuration.persistance")

