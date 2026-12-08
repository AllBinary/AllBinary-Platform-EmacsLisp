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

(defclass NullRecordComparator (JObject)
  ())

(JR.registerInterfaces (quote NullRecordComparator) (quote (RecordComparator )))

(defvar NullRecordComparator.jcell_NULL_RECORD_COMPARATOR :jnone)
(defun NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR ()
  (when (eq NullRecordComparator.jcell_NULL_RECORD_COMPARATOR :jnone) (setq NullRecordComparator.jcell_NULL_RECORD_COMPARATOR nil) (setq NullRecordComparator.jcell_NULL_RECORD_COMPARATOR (NullRecordComparator.jnew_0)))
  NullRecordComparator.jcell_NULL_RECORD_COMPARATOR)
(defun NullRecordComparator.jset_NULL_RECORD_COMPARATOR (value) (setq NullRecordComparator.jcell_NULL_RECORD_COMPARATOR value))
(gv-define-simple-setter NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR NullRecordComparator.jset_NULL_RECORD_COMPARATOR)

(defun NullRecordComparator.jnew_0 ()
  (let ((this (make-instance 'NullRecordComparator)))
    (NullRecordComparator.jinit_0 this)
    this))

(defun NullRecordComparator.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_compare_2) (cl-defgeneric jm_compare_2 (this p1 p2)))
(cl-defmethod jm_compare_2 ((this NullRecordComparator) l_rec1 l_rec2)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))
(JR.inheritStatics "NullRecordComparator" "RecordComparator")


(JR.classPackage "NullRecordComparator" "org.allbinary.game.configuration.persistance")

