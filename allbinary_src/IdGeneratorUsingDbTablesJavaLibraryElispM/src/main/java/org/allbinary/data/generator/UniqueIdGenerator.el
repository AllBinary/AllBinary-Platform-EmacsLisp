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
;;;; package org.allbinary.data.generator

(defclass UniqueIdGenerator (JObject)
  ((f_logUtil :initform nil)
   (f_idGeneratorEntity :initform nil)
   (f_name :initform nil)))

(JR.registerInterfaces (quote UniqueIdGenerator) (quote (IdGeneratorInterface )))

(defvar UniqueIdGenerator.jcell_EXT :jnone)
(defun UniqueIdGenerator.jstatic_EXT ()
  (when (eq UniqueIdGenerator.jcell_EXT :jnone) (setq UniqueIdGenerator.jcell_EXT nil) (setq UniqueIdGenerator.jcell_EXT ".unq"))
  UniqueIdGenerator.jcell_EXT)
(defun UniqueIdGenerator.jset_EXT (value) (setq UniqueIdGenerator.jcell_EXT value))
(gv-define-simple-setter UniqueIdGenerator.jstatic_EXT UniqueIdGenerator.jset_EXT)

    
(defun UniqueIdGenerator.jnew_0 ()
  (let ((this (make-instance 'UniqueIdGenerator)))
    (UniqueIdGenerator.jinit_0 this)
    this))

(defun UniqueIdGenerator.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_idGeneratorEntity) (IdGeneratorEntityFactory.jm_getInstance_0))))
  this)

    
(unless (fboundp 'jm_initialize_1) (cl-defgeneric jm_initialize_1 (this p1)))
(cl-defmethod jm_initialize_1 ((this UniqueIdGenerator) l_value)
  (let (l_vector l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_vector (BasicArrayListD.jnew_0))
            (jm_add_1 l_vector (JR.lexicalField this 'f_name))
            (jm_add_1 l_vector (JR.toString (JR.str l_value)))
            (jm_insert_1 (JR.lexicalField this 'f_idGeneratorEntity) l_vector)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_IDLOGGING))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "initialize" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setFile_2) (cl-defgeneric jm_setFile_2 (this p1 p2)))
(cl-defmethod jm_setFile_2 ((this UniqueIdGenerator) l_filePathName l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_getNext_0) (cl-defgeneric jm_getNext_0 (this)))
(cl-defmethod jm_getNext_0 ((this UniqueIdGenerator))
  (let (l_idLong l_newValue l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_idLong (jm_get_1 (JR.lexicalField this 'f_idGeneratorEntity) (JR.lexicalField this 'f_name)))
            (setf l_newValue (JR.str (JR.i64 (+ (jm_longValue_0 l_idLong) 1))))
            (jm_update_2 (JR.lexicalField this 'f_idGeneratorEntity) (JR.lexicalField this 'f_name) l_newValue)
            (cl-return-from jreturn (jm_toString_0 l_idLong))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_IDLOGGING))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "getNext" l_e)))
            (cl-return-from jreturn "Error"))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "UniqueIdGenerator" "IdGeneratorInterface")


(JR.classPackage "UniqueIdGenerator" "org.allbinary.data.generator")

