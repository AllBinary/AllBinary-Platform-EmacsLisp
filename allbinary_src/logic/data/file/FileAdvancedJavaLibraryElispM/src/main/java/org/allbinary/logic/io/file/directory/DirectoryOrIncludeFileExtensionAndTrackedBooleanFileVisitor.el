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
;;;; package org.allbinary.logic.io.file.directory

(defclass DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor (IncludeFileExtensionsBooleanFileVisitor)
  ((f_trackedStrings :initform nil)
   (f_gitProcessHelper :initform nil)
   (f_includesString :initform nil)))

    
(defun DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_1 (l_filterStringBasicArrayList)
  (let ((this (make-instance 'DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor)))
    (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_1 this l_filterStringBasicArrayList)
    this))

(defun DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_1 (this l_filterStringBasicArrayList)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IncludeFileExtensionsBooleanFileVisitor" 1 this l_filterStringBasicArrayList)
    (setf (slot-value this 'f_trackedStrings) (TrackedStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gitProcessHelper) (GitProcessHelper.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_includesString) nil)))
  this)

    
(defun DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_2 (l_filterStringBasicArrayList l_includesString)
  (let ((this (make-instance 'DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor)))
    (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_2 this l_filterStringBasicArrayList l_includesString)
    this))

(defun DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_2 (this l_filterStringBasicArrayList l_includesString)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IncludeFileExtensionsBooleanFileVisitor" 1 this l_filterStringBasicArrayList)
    (setf (slot-value this 'f_trackedStrings) (TrackedStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gitProcessHelper) (GitProcessHelper.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_includesString) l_includesString)))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor) l_file)
  (if (or (and l_file (with-no-warnings (cl-next-method-p)) (cl-find-class 'AbFile) (not (JR.instanceOf l_file 'AbFile)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_isDirectory_0 l_file)
            (progn
            (cl-return-from jreturn t)))
        (if (or (null (JR.lexicalField this 'f_includesString)) (>= (jm_indexOf_1 (jm_getAbsolutePath_0 l_file) (JR.lexicalField this 'f_includesString)) 0))
            (progn
            (cl-return-from jreturn (JR.superCall (quote IncludeFileExtensionsBooleanFileVisitor) (function jm_visit_1) this l_file)))
            (progn
            (cl-return-from jreturn nil)))))))

    
(unless (fboundp 'jm_visit_2) (cl-defgeneric jm_visit_2 (this p1 p2)))
(cl-defmethod jm_visit_2 ((this DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor) l_file l_fileNameString)
  (if (or (and l_file (with-no-warnings (cl-next-method-p)) (cl-find-class 'AbFile) (not (JR.instanceOf l_file 'AbFile)))) (cl-call-next-method)
  (let (l_filePath)
    (cl-block jreturn
        (setf l_filePath (jm_getPath_0 l_file))
        (if (JR.superCall (quote IncludeFileExtensionsBooleanFileVisitor) (function jm_visit_2) this l_file l_fileNameString)
            (progn
            (if (not (or (or (JR.contains l_filePath (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_APPLICATION)) (JR.contains l_filePath (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_APP))) (JR.contains l_filePath (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_HTML_TEMP))))
                (progn
                (if (not (or (JR.contains l_filePath (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_TARGET_PATH_WINDOWS)) (JR.contains l_filePath (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_TARGET_PATH_UNIX))))
                    (progn
                    (if (jm_isTracked_1 (JR.lexicalField this 'f_gitProcessHelper) l_file)
                        (progn
                        (cl-return-from jreturn t))
                        (progn
                        nil)))
                    (progn
                    nil)))
                (progn
                nil))))
        (cl-return-from jreturn nil)))))

    
(defun DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jm_main_1 (l_args)
  (let (l_commonFileStrings l_list l_filePath l_result)
    (cl-block jreturn
        (setf l_commonFileStrings (CommonDataFileStrings.jm_getInstance_0))
        (setf l_list (BasicArrayListD.jnew_0))
        (jm_add_1 l_list (slot-value l_commonFileStrings 'f_JAVA))
        (setf l_filePath (JR.unescape "G:\\\\mnt\\\\bc\\\\mydev\\\\games\\\\ZeptoRacer\\\\platform\\\\j2se\\\\ZeptoRacerStaticPathsJ2SEM\\\\target\\\\dependency\\\\org\\\\allbinary\\\\logic\\\\system\\\\security\\\\licensing\\\\ZeptoRacerPCClientInformation.java"))
        (setf l_result (jm_visit_1 (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_1 l_list) (AbFile.jm_createAbFileFromRawPath_1 l_filePath)))
        (JR.println (JR.concat (JR.concat l_filePath " is Tracked: ") (JR.boolean l_result))))))
(JR.inheritStatics "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor" "IncludeFileExtensionsBooleanFileVisitor")


(JR.classPackage "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor" "org.allbinary.logic.io.file.directory")

