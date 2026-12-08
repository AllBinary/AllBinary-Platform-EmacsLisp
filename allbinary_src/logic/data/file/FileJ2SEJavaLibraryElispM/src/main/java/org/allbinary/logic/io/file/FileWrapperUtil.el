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

(defclass FileWrapperUtil (JObject)
  ())

(defun FileWrapperUtil.jnew_0 ()
  (let ((this (make-instance 'FileWrapperUtil)))
    (FileWrapperUtil.jinit_0 this)
    this))

(defun FileWrapperUtil.jinit_0 (this)
  this)

    
(defun FileWrapperUtil.jm_wrapFiles_1 (l_files)
  (let (l_abFileArray l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_abFileArray (JR.newArray nil (length l_files)))
            (progn
                (setf l_index (JR.i32 (- (length l_files) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (setf (aref l_abFileArray l_index) (AbFile.jnew_1 (aref l_files l_index))))
                    (setf l_index (JR.i32 (- l_index 1))))))
            (cl-return-from jreturn l_abFileArray)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putSE_4 "Exception Wrapping Files" "FileWrapperUtil" "wrapFiles" l_e)
            (cl-return-from jreturn (JR.newArray nil 0)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun FileWrapperUtil.jm_wrapFile_1 (l_file)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (AbFile.jnew_1 l_file))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putSE_4 "Exception Wrapping File" "FileWrapperUtil" "wrapFile" l_e)
            (cl-return-from jreturn (AbFile.jstatic_NULL_FILE)))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "FileWrapperUtil" "org.allbinary.logic.io.file")

