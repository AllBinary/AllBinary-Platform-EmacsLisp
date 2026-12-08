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
   (f_newFile :initform nil)
   (f_id :initform 0)))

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
    
    (setf (slot-value this 'f_id) 0)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_initialize_1) (cl-defgeneric jm_initialize_1 (this p1)))
(cl-defmethod jm_initialize_1 ((this UniqueIdGenerator) l_value)
  (let (l_idData l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_createNewFile_0 (JR.lexicalField this 'f_newFile))
            (setf l_idData (jm_getInstanceForAbFile_1 (DataOutputStreamFactory.jm_getInstance_0) (JR.lexicalField this 'f_newFile)))
            (jm_writeLong_1 l_idData l_value)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_IDLOGGING))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "initialize" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setFile_2) (cl-defgeneric jm_setFile_2 (this p1 p2)))
(cl-defmethod jm_setFile_2 ((this UniqueIdGenerator) l_filePathName l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_newFile) (AbFile.jm_createAbFile_1 l_filePathName)))))

    
(unless (fboundp 'jm_getNext_0) (cl-defgeneric jm_getNext_0 (this)))
(cl-defmethod jm_getNext_0 ((this UniqueIdGenerator))
  (let (l_idData l_idOutData l_idFile l_idOutFile l_idLong l_commonStrings)
    (cl-block jreturn
        (setf l_idData nil)
        (setf l_idOutData nil)
        (unwind-protect (condition-case jcaught (progn
            (setf l_idFile (AbFileInputStream.jm_createFromAbFile_1 (JR.lexicalField this 'f_newFile)))
            (setf l_idData (AbDataInputStream.jnew_1 l_idFile))
            (setf (JR.lexicalField this 'f_id) (jm_readLong_0 l_idData))
            (setf l_idOutFile (AbFileOutputStream.jm_createFromAbFile_1 (JR.lexicalField this 'f_newFile)))
            (setf l_idOutData (AbDataOutputStream.jnew_1 l_idOutFile))
            (jm_writeLong_1 l_idOutData (JR.i64 (+ (JR.lexicalField this 'f_id) 1)))
            (setf l_idLong (JR.lexicalField this 'f_id))
            (cl-return-from jreturn (jm_toString_0 l_idLong))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_IDLOGGING))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "getNext" l_e)))
            (cl-return-from jreturn "Error"))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_idData)
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_idOutData))))))
(JR.inheritStatics "UniqueIdGenerator" "IdGeneratorInterface")


(JR.classPackage "UniqueIdGenerator" "org.allbinary.data.generator")

