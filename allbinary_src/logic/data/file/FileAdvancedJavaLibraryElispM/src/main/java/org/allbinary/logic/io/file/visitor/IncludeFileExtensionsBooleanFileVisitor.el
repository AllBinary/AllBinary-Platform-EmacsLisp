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
;;;; package org.allbinary.logic.io.file.visitor

(defclass IncludeFileExtensionsBooleanFileVisitor (BooleanFileVisitor)
  ())

    
(defun IncludeFileExtensionsBooleanFileVisitor.jnew_1 (l_filterStringBasicArrayList)
  (let ((this (make-instance 'IncludeFileExtensionsBooleanFileVisitor)))
    (IncludeFileExtensionsBooleanFileVisitor.jinit_1 this l_filterStringBasicArrayList)
    this))

(defun IncludeFileExtensionsBooleanFileVisitor.jinit_1 (this l_filterStringBasicArrayList)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BooleanFileVisitor" 1 this l_filterStringBasicArrayList) nil)))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this IncludeFileExtensionsBooleanFileVisitor) l_file)
  (if (or (and l_file (with-no-warnings (cl-next-method-p)) (cl-find-class 'AbFile) (not (JR.instanceOf l_file 'AbFile)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (= (jm_size_0 (jm_getFilterStringBasicArrayList_0 this)) 0)
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn (JR.superCall (quote BooleanFileVisitor) (function jm_visit_1) this l_file))))))

    
(unless (fboundp 'jm_visit_2) (cl-defgeneric jm_visit_2 (this p1 p2)))
(cl-defmethod jm_visit_2 ((this IncludeFileExtensionsBooleanFileVisitor) l_file l_fileNameString)
  (if (or (and l_file (with-no-warnings (cl-next-method-p)) (cl-find-class 'AbFile) (not (JR.instanceOf l_file 'AbFile)))) (cl-call-next-method)
  (let (l_fileNameAndExtension l_startIndex l_fileName)
    (cl-block jreturn
        (setf l_fileNameAndExtension (jm_getPath_0 l_file))
        (if (> (length l_fileNameAndExtension) (length l_fileNameString))
            (progn
            (setf l_startIndex (JR.i32 (- (length l_fileNameAndExtension) (length l_fileNameString))))
            (setf l_fileName (JR.substring l_fileNameAndExtension l_startIndex))
            (if (= (JR.compareTo l_fileName l_fileNameString) 0)
                (progn
                (cl-return-from jreturn t)))))
        (cl-return-from jreturn nil)))))
(JR.inheritStatics "IncludeFileExtensionsBooleanFileVisitor" "BooleanFileVisitor")


(JR.classPackage "IncludeFileExtensionsBooleanFileVisitor" "org.allbinary.logic.io.file.visitor")

