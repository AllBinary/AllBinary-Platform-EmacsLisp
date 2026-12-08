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
;;;; package org.allbinary.logic.io.file

(defclass FileLockUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar FileLockUtil.jcell_instance :jnone)
(defun FileLockUtil.jstatic_instance ()
  (when (eq FileLockUtil.jcell_instance :jnone) (setq FileLockUtil.jcell_instance nil) (setq FileLockUtil.jcell_instance (FileLockUtil.jnew_0)))
  FileLockUtil.jcell_instance)
(defun FileLockUtil.jset_instance (value) (setq FileLockUtil.jcell_instance value))
(gv-define-simple-setter FileLockUtil.jstatic_instance FileLockUtil.jset_instance)

    
(defun FileLockUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileLockUtil.jstatic_instance)))))

    
(defun FileLockUtil.jnew_0 ()
  (let ((this (make-instance 'FileLockUtil)))
    (FileLockUtil.jinit_0 this)
    this))

(defun FileLockUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getAll_2) (cl-defgeneric jm_getAll_2 (this p1 p2)))
(cl-defmethod jm_getAll_2 ((this FileLockUtil) l_vector l_isReturnOnFailure)
  (let (l_fileLockVector l_size l_file l_fileLock l_index)
    (cl-block jreturn
        (setf l_fileLockVector (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_file (jm_get_1 l_vector l_index))
            (setf l_fileLock (jm_getLock_1 this l_file))
            (if (not (null l_fileLock))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "File Lock Obtained: " (jm_getAbsolutePath_0 l_file)) this "getAll")
                (jm_add_1 l_fileLockVector l_fileLock))
                (if l_isReturnOnFailure
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Total Locks Obtained: " (JR.str (jm_size_0 l_fileLockVector))) this "getAll")
                (cl-return-from jreturn l_fileLockVector)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Total Locks Obtained: " (JR.str (jm_size_0 l_fileLockVector))) this "getAll")
        (cl-return-from jreturn l_fileLockVector))))

    
(unless (fboundp 'jm_getAllPossible_1) (cl-defgeneric jm_getAllPossible_1 (this p1)))
(cl-defmethod jm_getAllPossible_1 ((this FileLockUtil) l_vector)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAll_2 this l_vector nil)))))

    
(unless (fboundp 'jm_getAllOrNone_1) (cl-defgeneric jm_getAllOrNone_1 (this p1)))
(cl-defmethod jm_getAllOrNone_1 ((this FileLockUtil) l_vector)
  (let (l_fileLockVector)
    (cl-block jreturn
        (setf l_fileLockVector (jm_getAll_2 this l_vector t))
        (if (/= (jm_size_0 l_vector) (jm_size_0 l_fileLockVector))
            (progn
            (cl-return-from jreturn (BasicArrayListD.jnew_0)))
            (progn
            (cl-return-from jreturn l_fileLockVector))))))

    
(JR.defmethod jm_getLock_1 ((this FileLockUtil) l_file)
  (JR.overload (list
    (list (lambda ( l_file) 
  (let ()
    (cl-block jreturn
        (unwind-protect (condition-case jcaught (progn
            (cl-return-from jreturn (jm_getLock_1 this (AbFileOutputStream.jm_createFromAbFileAppend_2 l_file t)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Exception returns null" this "getLock" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            nil))))) (list "L:AbFile"))
    (list (lambda ( l_fileOutputStream) 
  (let (l_fileLock)
    (cl-block jreturn
        (unwind-protect (condition-case jcaught (progn
            (setf l_fileLock (jm_getLock_1 this (jm_getChannel_0 l_fileOutputStream)))
            (cl-return-from jreturn l_fileLock)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Exception returns null" this "getLock" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Finally - Closing FileOutputStream" this "getLock")
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_fileOutputStream)))))) (list "L:AbFileOutputStream"))
    (list (lambda ( l_fileChannel) 
  (let (l_fileLock)
    (cl-block jreturn
        (unwind-protect (condition-case jcaught (progn
            (setf l_fileLock (jm_tryLock_0 l_fileChannel))
            (cl-return-from jreturn l_fileLock)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Exception returns null" this "getLock" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Finally - Closing FileChannel" this "getLock")
            (jm_close_0 l_fileChannel)))))) (list "L:FileChannel"))) l_file))

    
    

(JR.classPackage "FileLockUtil" "org.allbinary.logic.io.file")

