;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.image.gui

(defclass CreateIconImagesJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_imageProcessorInput :initform nil)
   (f_aboveJButton :initform nil)))

(JR.registerInterfaces (quote CreateIconImagesJPanel) (quote (ImageProcessorInputCompositeInterface )))

    
(defun CreateIconImagesJPanel.jnew_1 (l_imageProcessorInput)
  (let ((this (make-instance 'CreateIconImagesJPanel)))
    (CreateIconImagesJPanel.jinit_1 this l_imageProcessorInput)
    this))

(defun CreateIconImagesJPanel.jinit_1 (this l_imageProcessorInput)
  (let (l_numberStringArray l_index l_araster)
    (cl-block jreturn
        (progn (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
     nil)
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_imageProcessorInput) l_imageProcessorInput)
        (setf l_numberStringArray (JR.newArray nil 101))
        (setf (aref l_numberStringArray 0) (JR.str (JR.i32 (- 1))))
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index 100)
                (cl-block jcontinue
            (setf (aref l_numberStringArray l_index) (JR.str l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_araster (jm_getAlphaRaster_0 (aref (jm_getBufferedImageArray_0 (JR.lexicalField this 'f_imageProcessorInput)) 0)))
        (if (null l_araster)
            (progn
            (JR.println "there is no Alpha channel!!!!!!!!!"))
            (progn
            (JR.println "Alpha channel found !")))))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this CreateIconImagesJPanel))
  (let (l_logUtil l_imageUtil l_stringMaker l_imageProcessorInput l_files l_iconWidthList l_iconHeightList l_ANDROID l_IOS l_size l_width l_height l_generatedBufferedImageArray l_imagePersistanceUtil l_filePath l_endIndex l_path l_newFilePath l_index l_index2)
    (cl-block jreturn
        (jm_start_0 (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_CreateIconImagesJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let (l_logUtil l_imageUtil l_stringMaker l_imageProcessorInput l_files l_iconWidthList l_iconHeightList l_ANDROID l_IOS l_size l_width l_height l_generatedBufferedImageArray l_imagePersistanceUtil l_filePath l_endIndex l_path l_newFilePath l_index l_index2)
    (cl-block jreturn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (condition-case jcaught (progn
                    (setf l_imageUtil (ImageUtil.jm_getInstance_0))
                    (setf l_stringMaker (StringMaker.jnew_0))
                    (setf l_imageProcessorInput (jm_getImageProcessorInput_0 (JR.enclosing this 'CreateIconImagesJPanel)))
                    (setf l_files (jm_getFiles_0 l_imageProcessorInput))
                    (setf l_iconWidthList (BasicArrayListD.jnew_0))
                    (setf l_iconHeightList (BasicArrayListD.jnew_0))
                    (jm_add_1 l_iconWidthList 864)
                    (jm_add_1 l_iconHeightList 864)
                    (setf l_ANDROID "android-icon-")
                    (setf l_IOS "ios-icon-")
                    (setf l_size (jm_size_0 l_iconWidthList))
                    (setf l_width 0)
                    (setf l_height 0)
                    (progn
                        (setf l_index2 0)
                        (cl-block jbreak (while (< l_index2 l_size)
                            (cl-block jcontinue
                        (setf l_width (jm_intValue_0 (jm_get_1 l_iconWidthList l_index2)))
                        (setf l_height (jm_intValue_0 (jm_get_1 l_iconHeightList l_index2)))
                        (setf l_generatedBufferedImageArray (jm_createBufferedImage3_4 l_imageUtil (jm_getBufferedImageArray_0 l_imageProcessorInput) l_width l_height t))
                        (setf l_imagePersistanceUtil (ImagePersistanceUtil.jm_getInstance_0))
                        (progn
                            (setf l_index 0)
                            (cl-block jbreak (while (< l_index (length l_generatedBufferedImageArray))
                                (cl-block jcontinue
                            (setf l_filePath (jm_getAbsolutePath_0 (aref l_files l_index)))
                            (setf l_endIndex (JR.lastIndexOf l_filePath 92))
                            (setf l_path (JR.substring l_filePath 0 (JR.i32 (+ l_endIndex 1))))
                            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                            (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 l_stringMaker l_path) l_ANDROID) l_width) (slot-value (CanvasStrings.jm_getInstance_0) 'f__PNG))
                            (setf l_newFilePath (jm_toString_0 l_stringMaker))
                            (jm_saveWithBatik_2 l_imagePersistanceUtil (AbFile.jm_createAbFile_1 l_newFilePath) (aref l_generatedBufferedImageArray l_index))
                            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                            (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 l_stringMaker l_path) l_IOS) l_width) (slot-value (CanvasStrings.jm_getInstance_0) 'f__PNG))
                            (setf l_newFilePath (jm_toString_0 l_stringMaker))
                            (jm_saveWithBatik_2 l_imagePersistanceUtil (AbFile.jm_createAbFile_1 l_newFilePath) (aref l_generatedBufferedImageArray l_index)))
                                (setf l_index (JR.i32 (+ l_index 1)))))))
                            (setf l_index2 (JR.i32 (+ l_index2 1))))))
                    (jm_repaint_0 (jm_getParent_0 (JR.enclosing this 'CreateIconImagesJPanel)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_put_4 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "Thread" 0 janon ) janon)))))

    
(unless (fboundp 'jm_getImageProcessorInput_0) (cl-defgeneric jm_getImageProcessorInput_0 (this)))
(cl-defmethod jm_getImageProcessorInput_0 ((this CreateIconImagesJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageProcessorInput)))))

    
(unless (fboundp 'jm_setImageProcessorInput_1) (cl-defgeneric jm_setImageProcessorInput_1 (this p1)))
(cl-defmethod jm_setImageProcessorInput_1 ((this CreateIconImagesJPanel) l_imageProcessorInput)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageProcessorInput) l_imageProcessorInput))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this CreateIconImagesJPanel))
  (let (l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_aboveJButton) (JButton.jnew_0))
        (jm_setText_1 (JR.lexicalField this 'f_aboveJButton) "Process")
        (jm_addActionListener_1 (JR.lexicalField this 'f_aboveJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_CreateIconImagesJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_aboveJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_aboveJButton)) 0 335 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addComponent_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (JR.lexicalField this 'f_aboveJButton)) 286 (Short.jstatic_MAX_VALUE)))))))

    
(unless (fboundp 'jm_aboveJButtonActionPerformed_1) (cl-defgeneric jm_aboveJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_aboveJButtonActionPerformed_1 ((this CreateIconImagesJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_process_0 this))))
(JR.inheritStatics "CreateIconImagesJPanel" "JPanel")
(JR.inheritStatics "CreateIconImagesJPanel" "ImageProcessorInputCompositeInterface")


(JR.classPackage "CreateIconImagesJPanel" "org.allbinary.image.gui")

(defclass JAnonymous_org_allbinary_image_gui_CreateIconImagesJPanel_1 (Thread) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_image_gui_CreateIconImagesJPanel_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_image_gui_CreateIconImagesJPanel_2 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_CreateIconImagesJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

